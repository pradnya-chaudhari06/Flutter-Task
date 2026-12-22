import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/presentation/widgets/neumorphic_surfaces.dart';
import 'package:flutter/material.dart';

/// Reusable centered empty/offline/error state view inside a calm Soft
/// Neumorphic raised surface that scrolls safely on compact viewports and
/// large text scales.
class AppCenteredStateView extends StatelessWidget {
  const AppCenteredStateView({
    super.key,
    required this.icon,
    this.iconColor,
    this.iconBackgroundColor,
    required this.title,
    required this.description,
    this.action,
  });

  final IconData icon;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final String title;
  final String description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NeumorphicColors.of(context);
    final resolvedIconColor = iconColor ?? theme.colorScheme.onSurfaceVariant;
    final resolvedIconBg = iconBackgroundColor ?? colors.surfaceRecessed;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Semantics(
                container: true,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: NeumorphicSurface(
                    style: NeumorphicStyle.raised,
                    borderRadius: AppSpacing.radiusXl,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                      vertical: AppSpacing.xl + 4,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        NeumorphicIconWell(
                          icon: icon,
                          size: 64,
                          iconSize: 30,
                          iconColor: resolvedIconColor,
                          backgroundColor: resolvedIconBg,
                          circular: true,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          title,
                          style: theme.textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          description,
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        if (action != null) ...[
                          const SizedBox(height: AppSpacing.xl),
                          action!,
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
