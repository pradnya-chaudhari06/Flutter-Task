import 'dart:async';

import 'package:contacts_manager/app/providers.dart';
import 'package:contacts_manager/app/router.dart';
import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/core/constants/app_constants.dart';
import 'package:contacts_manager/core/errors/app_failure.dart';
import 'package:contacts_manager/presentation/controllers/contacts_list_controller.dart';
import 'package:contacts_manager/presentation/widgets/contact_list_tile.dart';
import 'package:contacts_manager/presentation/widgets/contacts_state_views.dart';
import 'package:contacts_manager/presentation/widgets/neumorphic_surfaces.dart';
import 'package:contacts_manager/presentation/widgets/responsive_content_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Offline-first, reactive, paginated, and searchable Contacts List screen.
class ContactsListScreen extends ConsumerStatefulWidget {
  const ContactsListScreen({super.key});

  @override
  ConsumerState<ContactsListScreen> createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends ConsumerState<ContactsListScreen> {
  static const double _paginationTriggerThresholdPx = 200;

  late final ScrollController _scrollController;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _searchController = TextEditingController();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }
    final currentState = ref.read(contactsListControllerProvider);
    if (currentState.isSearchActive) {
      return;
    }
    final position = _scrollController.position;
    if (position.pixels >=
        position.maxScrollExtent - _paginationTriggerThresholdPx) {
      unawaited(
        ref.read(contactsListControllerProvider.notifier).loadNextPage(),
      );
    }
  }

  void _handleClearSearch() {
    _searchController.clear();
    ref.read(contactsListControllerProvider.notifier).clearSearch();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AppFailure?>(
      contactsListControllerProvider.select((state) => state.refreshFailure),
      (previous, next) {
        if (next == null || next == previous || !mounted) {
          return;
        }
        final messenger = ScaffoldMessenger.maybeOf(context);
        if (messenger == null) {
          return;
        }
        messenger.hideCurrentSnackBar();
        messenger.showSnackBar(
          SnackBar(
            content: Text(next.userMessage),
            action: SnackBarAction(
              label: 'Retry',
              onPressed: () {
                unawaited(
                  ref.read(contactsListControllerProvider.notifier).refresh(),
                );
              },
            ),
          ),
        );
        ref.read(contactsListControllerProvider.notifier).clearRefreshFailure();
      },
    );

    final state = ref.watch(contactsListControllerProvider);
    final hasTransport = ref
        .watch(connectivityStatusProvider)
        .maybeWhen(data: (value) => value, orElse: () => true);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        actions: [
          if (!hasTransport)
            const Padding(
              padding: EdgeInsetsDirectional.only(end: AppSpacing.xs),
              child: _OfflineAppBarBadge(),
            ),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
            child: IconButton(
              tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
              onPressed: () => unawaited(
                ref
                    .read(themeModeProvider.notifier)
                    .toggleLightDark(Theme.of(context).brightness),
              ),
              icon: Icon(
                isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add contact',
        onPressed: () => GoRouter.maybeOf(context)?.push(AppRoutes.contactNew),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            ResponsiveContentFrame(
              child: _SearchBarHeader(
                controller: _searchController,
                isSearchingRemote: state.isSearchingRemote,
                searchFailure: state.isSearchActive
                    ? state.searchFailure
                    : null,
                onChanged: (value) => ref
                    .read(contactsListControllerProvider.notifier)
                    .onSearchChanged(value),
                onClear: _handleClearSearch,
                onRetrySearch: () => unawaited(
                  ref
                      .read(contactsListControllerProvider.notifier)
                      .retrySearch(),
                ),
              ),
            ),
            Expanded(
              child: ResponsiveContentFrame(
                child: _buildBody(context, state, hasTransport: hasTransport),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ContactsListState state, {
    required bool hasTransport,
  }) {
    final controller = ref.read(contactsListControllerProvider.notifier);

    if (state.contacts.isNotEmpty) {
      final showPaginationFooter = !state.isSearchActive;
      final itemCount = state.contacts.length + (showPaginationFooter ? 1 : 0);

      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: ListView.separated(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xl + 64,
          ),
          itemCount: itemCount,
          separatorBuilder: (context, index) =>
              const SizedBox(height: AppSpacing.md),
          itemBuilder: (context, index) {
            if (showPaginationFooter && index == state.contacts.length) {
              return ContactsPaginationFooter(
                isLoadingMore: state.isLoadingMore,
                hasMore: state.hasMore,
                failure: state.paginationFailure,
                onRetry: controller.retryNextPage,
              );
            }
            final contact = state.contacts[index];
            return ContactListTile(
              contact: contact,
              onTap: () => GoRouter.maybeOf(
                context,
              )?.push(AppRoutes.contactDetailPath(contact.localId)),
            );
          },
        ),
      );
    }

    if (state.isSearchActive) {
      return ContactsSearchEmptyView(
        query: state.searchQuery,
        onClear: _handleClearSearch,
      );
    }

    if (!state.hasLocalSnapshot || state.isInitialLoading) {
      return const ContactsLoadingView();
    }

    final failure = state.initialLoadFailure ?? state.localStreamFailure;
    if (failure != null) {
      final isOffline =
          !hasTransport ||
          failure is NetworkFailure ||
          failure is TimeoutFailure;
      if (isOffline) {
        return ContactsOfflineEmptyView(onRetry: controller.retryInitialLoad);
      }
      return ContactsErrorView(
        failure: failure,
        onRetry: controller.retryInitialLoad,
      );
    }

    if (!hasTransport && !state.hasAttemptedRemoteLoad) {
      return ContactsOfflineEmptyView(onRetry: controller.retryInitialLoad);
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ContactsEmptyView(onRefresh: controller.refresh),
    );
  }
}

class _SearchBarHeader extends StatefulWidget {
  const _SearchBarHeader({
    required this.controller,
    required this.isSearchingRemote,
    required this.searchFailure,
    required this.onChanged,
    required this.onClear,
    required this.onRetrySearch,
  });

  final TextEditingController controller;
  final bool isSearchingRemote;
  final AppFailure? searchFailure;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final VoidCallback onRetrySearch;

  @override
  State<_SearchBarHeader> createState() => _SearchBarHeaderState();
}

class _SearchBarHeaderState extends State<_SearchBarHeader> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Focus(
            onFocusChange: (focused) {
              if (focused != _isFocused && mounted) {
                setState(() {
                  _isFocused = focused;
                });
              }
            },
            child: NeumorphicSurface(
              style: NeumorphicStyle.recessed,
              borderColor: _isFocused
                  ? colors.accentPrimary
                  : colors.borderSubtle,
              borderWidth: _isFocused ? 1.5 : 1.0,
              borderRadius: AppSpacing.radiusLg,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: widget.controller,
                builder: (context, value, _) {
                  return TextField(
                    controller: widget.controller,
                    onChanged: widget.onChanged,
                    textInputAction: TextInputAction.search,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      filled: false,
                      hintText: 'Search by name or email',
                      prefixIcon: Icon(
                        Icons.search,
                        color: _isFocused
                            ? colors.accentInk
                            : colors.textSecondary,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.md + 2,
                      ),
                      suffixIcon: value.text.isNotEmpty
                          ? IconButton(
                              tooltip: 'Clear search',
                              onPressed: widget.onClear,
                              icon: Icon(
                                Icons.clear,
                                color: colors.textSecondary,
                              ),
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
          ),
          if (widget.isSearchingRemote)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs + 2),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: const LinearProgressIndicator(minHeight: 2.5),
              ),
            ),
          if (widget.searchFailure != null)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: NeumorphicSurface(
                style: NeumorphicStyle.raised,
                backgroundColor: colors.pendingBg,
                borderColor: colors.pending.withValues(alpha: 0.24),
                borderRadius: AppSpacing.radiusMd,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs + 2,
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, size: 16, color: colors.pending),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        widget.searchFailure!.userMessage,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.pending,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    TextButton(
                      onPressed: widget.onRetrySearch,
                      style: TextButton.styleFrom(
                        foregroundColor: colors.pending,
                      ),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _OfflineAppBarBadge extends StatelessWidget {
  const _OfflineAppBarBadge();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NeumorphicColors.of(context);
    return Semantics(
      label: 'Offline mode: showing cached contacts',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.localOnlyBg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: colors.localOnly.withValues(alpha: 0.22)),
          boxShadow: [
            BoxShadow(
              color: colors.softShadow.withValues(alpha: 0.45),
              offset: const Offset(1, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + 2,
            vertical: 5,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_off_outlined, size: 14, color: colors.localOnly),
              const SizedBox(width: AppSpacing.xs),
              Text(
                'Offline',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.localOnly,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
