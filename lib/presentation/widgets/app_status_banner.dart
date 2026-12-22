import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/presentation/widgets/neumorphic_surfaces.dart';
import 'package:flutter/material.dart';

/// Semantic severity tone for [AppStatusBanner].
enum AppBannerTone { info, success, warning, failure }

/// Reusable Soft Neumorphic status banner aligned with [NeumorphicColors] and
/// accessible semantics.
class AppStatusBanner extends StatelessWidget {
  const AppStatusBanner({
    super.key,
    required this.tone,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final AppBannerTone tone;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NeumorphicColors.of(context);
    final visual = _visualFor(tone, colors);
    final hasAction = actionLabel != null && onAction != null;

    return Semantics(
      container: true,
      liveRegion: tone == AppBannerTone.failure,
      child: NeumorphicSurface(
        style: NeumorphicStyle.raised,
        backgroundColor: visual.background,
        borderColor: visual.foreground.withValues(alpha: 0.24),
        borderRadius: AppSpacing.radiusMd,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 2,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: colors.surfacePrimary.withValues(alpha: 0.78),
                shape: BoxShape.circle,
              ),
              child: Icon(visual.icon, size: 17, color: visual.foreground),
            ),
            const SizedBox(width: AppSpacing.sm + 2),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: visual.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (hasAction) ...[
              const SizedBox(width: AppSpacing.xs),
              TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  foregroundColor: visual.foreground,
                  backgroundColor: colors.surfacePrimary.withValues(
                    alpha: 0.72,
                  ),
                ),
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }

  _BannerVisual _visualFor(AppBannerTone tone, NeumorphicColors colors) {
    return switch (tone) {
      AppBannerTone.info => _BannerVisual(
        icon: Icons.info_outline,
        foreground: colors.inFlight,
        background: colors.inFlightBg,
      ),
      AppBannerTone.success => _BannerVisual(
        icon: Icons.check_circle_outline,
        foreground: colors.synced,
        background: colors.syncedBg,
      ),
      AppBannerTone.warning => _BannerVisual(
        icon: Icons.warning_amber_rounded,
        foreground: colors.pending,
        background: colors.pendingBg,
      ),
      AppBannerTone.failure => _BannerVisual(
        icon: Icons.error_outline,
        foreground: colors.failed,
        background: colors.failedBg,
      ),
    };
  }
}

class _BannerVisual {
  const _BannerVisual({
    required this.icon,
    required this.foreground,
    required this.background,
  });

  final IconData icon;
  final Color foreground;
  final Color background;
}
