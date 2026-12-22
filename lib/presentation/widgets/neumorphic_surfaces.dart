import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Visual elevation treatment for [NeumorphicSurface].
enum NeumorphicStyle { raised, recessed }

/// Reusable Soft Neumorphic container providing theme-aware raised cards and
/// subtly tinted recessed wells with optional tactile press feedback.
class NeumorphicSurface extends StatefulWidget {
  const NeumorphicSurface({
    required this.child,
    this.style = NeumorphicStyle.raised,
    this.borderRadius = AppSpacing.radiusMd,
    this.padding,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth = 1.0,
    this.onTap,
    this.minHeight,
    super.key,
  });

  final Widget child;
  final NeumorphicStyle style;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderWidth;
  final VoidCallback? onTap;
  final double? minHeight;

  /// Soft dual-shadow decoration for raised surfaces.
  static BoxDecoration raisedDecoration({
    required NeumorphicColors colors,
    Color? color,
    Color? borderColor,
    double borderWidth = 1.0,
    double borderRadius = AppSpacing.radiusMd,
    bool pressed = false,
  }) {
    final resolvedBg = pressed
        ? colors.surfaceSecondary
        : (color ?? colors.surfacePrimary);
    return BoxDecoration(
      color: resolvedBg,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderColor ?? colors.borderSubtle,
        width: borderWidth,
      ),
      boxShadow: pressed
          ? [
              BoxShadow(
                color: colors.softShadow.withValues(alpha: 0.45),
                offset: const Offset(1, 2),
                blurRadius: 6,
              ),
            ]
          : [
              BoxShadow(
                color: colors.highlightShadow,
                offset: const Offset(-3, -3),
                blurRadius: 8,
              ),
              BoxShadow(
                color: colors.softShadow,
                offset: const Offset(4, 5),
                blurRadius: 14,
              ),
            ],
    );
  }

  /// Softly tinted recessed surface with subtle top-left depth and crisp border.
  static BoxDecoration recessedDecoration({
    required NeumorphicColors colors,
    Color? color,
    Color? borderColor,
    double borderWidth = 1.0,
    double borderRadius = AppSpacing.radiusMd,
  }) {
    final resolvedBg = color ?? colors.surfaceRecessed;
    return BoxDecoration(
      color: resolvedBg,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: borderColor ?? colors.borderSubtle,
        width: borderWidth,
      ),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(resolvedBg, colors.recessedInnerShadow, 0.22)!,
          resolvedBg,
          Color.lerp(resolvedBg, colors.surfacePrimary, 0.35)!,
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: colors.recessedInnerHighlight,
          offset: const Offset(2, 2),
          blurRadius: 4,
        ),
      ],
    );
  }

  @override
  State<NeumorphicSurface> createState() => _NeumorphicSurfaceState();
}

class _NeumorphicSurfaceState extends State<NeumorphicSurface> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed == value || !mounted) {
      return;
    }
    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final radius = BorderRadius.circular(widget.borderRadius);
    final decoration = widget.style == NeumorphicStyle.raised
        ? NeumorphicSurface.raisedDecoration(
            colors: colors,
            color: widget.backgroundColor,
            borderColor: widget.borderColor,
            borderWidth: widget.borderWidth,
            borderRadius: widget.borderRadius,
            pressed: _isPressed,
          )
        : NeumorphicSurface.recessedDecoration(
            colors: colors,
            color: widget.backgroundColor,
            borderColor: widget.borderColor,
            borderWidth: widget.borderWidth,
            borderRadius: widget.borderRadius,
          );

    Widget content = widget.padding != null
        ? Padding(padding: widget.padding!, child: widget.child)
        : widget.child;

    if (widget.minHeight != null) {
      content = ConstrainedBox(
        constraints: BoxConstraints(minHeight: widget.minHeight!),
        child: content,
      );
    }

    if (widget.onTap != null) {
      content = Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          borderRadius: radius,
          onTap: widget.onTap,
          onHighlightChanged: _setPressed,
          child: content,
        ),
      );
    }

    final duration = disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 120);

    return AnimatedScale(
      scale: (_isPressed && !disableAnimations) ? 0.985 : 1.0,
      duration: duration,
      curve: Curves.easeOutCubic,
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeOutCubic,
        decoration: decoration,
        child: content,
      ),
    );
  }
}

/// Softly recessed or tinted icon container used in state views, detail rows,
/// and dialog headers.
class NeumorphicIconWell extends StatelessWidget {
  const NeumorphicIconWell({
    required this.icon,
    this.size = 44,
    this.iconSize = 20,
    this.iconColor,
    this.backgroundColor,
    this.borderRadius = AppSpacing.radiusMd,
    this.circular = false,
    super.key,
  });

  final IconData icon;
  final double size;
  final double iconSize;
  final Color? iconColor;
  final Color? backgroundColor;
  final double borderRadius;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    final colors = NeumorphicColors.of(context);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.surfaceRecessed,
        shape: circular ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circular ? null : BorderRadius.circular(borderRadius),
        border: Border.all(color: colors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: colors.softShadow.withValues(alpha: 0.55),
            offset: const Offset(2, 2),
            blurRadius: 6,
          ),
          BoxShadow(
            color: colors.highlightShadow.withValues(alpha: 0.8),
            offset: const Offset(-2, -2),
            blurRadius: 5,
          ),
        ],
      ),
      child: Icon(
        icon,
        size: iconSize,
        color: iconColor ?? colors.textSecondary,
      ),
    );
  }
}
