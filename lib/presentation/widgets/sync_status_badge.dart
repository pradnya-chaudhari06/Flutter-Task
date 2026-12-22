import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:flutter/material.dart';

/// Displays a color-independent, accessible Soft Neumorphic pill representing a
/// contact's persisted [SyncStatus].
class SyncStatusBadge extends StatelessWidget {
  const SyncStatusBadge({
    super.key,
    required this.status,
    this.compact = false,
  });

  final SyncStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NeumorphicColors.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final visual = _visualFor(status, colors);

    final horizontalPadding = compact ? AppSpacing.sm + 2 : AppSpacing.md + 2;
    final verticalPadding = compact ? 4.0 : 6.0;
    final iconSize = compact ? 13.0 : 15.0;
    final textStyle =
        (compact ? theme.textTheme.labelSmall : theme.textTheme.labelMedium)
            ?.copyWith(
              color: visual.foreground,
              fontWeight: FontWeight.w600,
              height: 1.15,
            );

    return Semantics(
      label: 'Sync status: ${visual.label}',
      excludeSemantics: true,
      child: AnimatedSwitcher(
        duration: disableAnimations
            ? Duration.zero
            : const Duration(milliseconds: 180),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: DecoratedBox(
          key: ValueKey<SyncStatus>(status),
          decoration: BoxDecoration(
            color: visual.background,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: visual.foreground.withValues(alpha: 0.22),
            ),
            boxShadow: [
              BoxShadow(
                color: colors.softShadow.withValues(alpha: 0.45),
                offset: const Offset(1, 2),
                blurRadius: 4,
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(visual.icon, size: iconSize, color: visual.foreground),
                const SizedBox(width: AppSpacing.xs + 1),
                Flexible(
                  child: Text(
                    visual.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _StatusVisual _visualFor(SyncStatus status, NeumorphicColors colors) {
    return switch (status) {
      SyncStatus.synced => _StatusVisual(
        label: 'Synced',
        icon: Icons.cloud_done_outlined,
        foreground: colors.synced,
        background: colors.syncedBg,
      ),
      SyncStatus.localOnly => _StatusVisual(
        label: 'Local only',
        icon: Icons.smartphone_outlined,
        foreground: colors.localOnly,
        background: colors.localOnlyBg,
      ),
      SyncStatus.pending => _StatusVisual(
        label: 'Pending',
        icon: Icons.schedule_outlined,
        foreground: colors.pending,
        background: colors.pendingBg,
      ),
      SyncStatus.inFlight => _StatusVisual(
        label: 'Syncing',
        icon: Icons.sync,
        foreground: colors.inFlight,
        background: colors.inFlightBg,
      ),
      SyncStatus.failed => _StatusVisual(
        label: 'Failed',
        icon: Icons.error_outline,
        foreground: colors.failed,
        background: colors.failedBg,
      ),
    };
  }
}

class _StatusVisual {
  const _StatusVisual({
    required this.label,
    required this.icon,
    required this.foreground,
    required this.background,
  });

  final String label;
  final IconData icon;
  final Color foreground;
  final Color background;
}
