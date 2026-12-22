import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/core/errors/app_failure.dart';
import 'package:contacts_manager/presentation/widgets/app_centered_state_view.dart';
import 'package:contacts_manager/presentation/widgets/app_status_banner.dart';
import 'package:contacts_manager/presentation/widgets/neumorphic_surfaces.dart';
import 'package:flutter/material.dart';

/// Initial loading indicator shown while first contacts page or cache loads.
class ContactsLoadingView extends StatelessWidget {
  const ContactsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: NeumorphicSurface(
          style: NeumorphicStyle.raised,
          borderRadius: AppSpacing.radiusXl,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl + 8,
            vertical: AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(strokeWidth: 2.8),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Loading contacts...',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Offline first-run empty-cache state with explicit retry button.
class ContactsOfflineEmptyView extends StatelessWidget {
  const ContactsOfflineEmptyView({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    return AppCenteredStateView(
      icon: Icons.cloud_off_outlined,
      iconColor: colors.localOnly,
      iconBackgroundColor: colors.localOnlyBg,
      title: "You're offline",
      description:
          'No contacts are saved on this device yet. Connect to the internet and tap Retry.',
      action: FilledButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh),
        label: const Text('Retry'),
      ),
    );
  }
}

/// User-safe error state with retry action when initial load fails.
class ContactsErrorView extends StatelessWidget {
  const ContactsErrorView({
    required this.failure,
    required this.onRetry,
    super.key,
  });

  final AppFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    return AppCenteredStateView(
      icon: Icons.error_outline,
      iconColor: colors.failed,
      iconBackgroundColor: colors.failedBg,
      title: "Couldn't load contacts",
      description: failure.userMessage,
      action: FilledButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh),
        label: const Text('Retry'),
      ),
    );
  }
}

/// Empty state after a successful load returning zero active contacts.
class ContactsEmptyView extends StatelessWidget {
  const ContactsEmptyView({required this.onRefresh, super.key});

  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    return AppCenteredStateView(
      icon: Icons.contacts_outlined,
      iconColor: colors.accentInk,
      iconBackgroundColor: colors.accentSoft,
      title: 'No contacts yet',
      description: 'Pull down or tap Refresh to load contacts.',
      action: OutlinedButton.icon(
        onPressed: onRefresh,
        icon: const Icon(Icons.refresh),
        label: const Text('Refresh'),
      ),
    );
  }
}

/// Empty search state when no cached or remote matches exist for [query].
class ContactsSearchEmptyView extends StatelessWidget {
  const ContactsSearchEmptyView({
    required this.query,
    required this.onClear,
    super.key,
  });

  final String query;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    return AppCenteredStateView(
      icon: Icons.search_off_outlined,
      iconColor: colors.lavenderInk,
      iconBackgroundColor: colors.lavenderBg,
      title: 'No matching contacts',
      description: 'No contacts match "$query".',
      action: OutlinedButton.icon(
        onPressed: onClear,
        icon: const Icon(Icons.clear),
        label: const Text('Clear search'),
      ),
    );
  }
}

/// Bottom list footer communicating next-page loading, retryable errors, or end.
class ContactsPaginationFooter extends StatelessWidget {
  const ContactsPaginationFooter({
    required this.isLoadingMore,
    required this.hasMore,
    required this.failure,
    required this.onRetry,
    super.key,
  });

  final bool isLoadingMore;
  final bool hasMore;
  final AppFailure? failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NeumorphicColors.of(context);
    if (isLoadingMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Center(
          child: NeumorphicSurface(
            style: NeumorphicStyle.raised,
            borderRadius: 999,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm + 2,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: AppSpacing.md),
                Flexible(
                  child: Text(
                    'Loading more contacts...',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (failure != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: AppStatusBanner(
          tone: AppBannerTone.failure,
          message: failure!.userMessage,
          actionLabel: 'Retry',
          onAction: onRetry,
        ),
      );
    }

    if (!hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Center(
          child: NeumorphicSurface(
            style: NeumorphicStyle.recessed,
            borderRadius: 999,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xs + 2,
            ),
            child: Text(
              'All contacts loaded',
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ),
        ),
      );
    }

    return const SizedBox(height: AppSpacing.lg);
  }
}
