import 'package:flutter/material.dart';

/// Centralized Light Soft Neumorphic color tokens anchored on a white-dominant
/// neutral palette with restrained cobalt accents.
abstract final class AppPalette {
  // Primary surfaces
  static const Color mainBackground = Color(0xFFF5F7FB);
  static const Color surfacePrimary = Color(0xFFFFFFFF);
  static const Color surfaceSecondary = Color(0xFFF0F3F8);
  static const Color surfaceRecessed = Color(0xFFEEF1F6);

  // Primary accent (used intentionally for primary CTAs, focus, and active states)
  static const Color accentPrimary = Color(0xFF4778E8);
  static const Color accentDeep = Color(0xFF315FC5);
  static const Color accentSoft = Color(0xFFEAF0FF);

  // Supporting pastel accents
  static const Color softLavender = Color(0xFFEEE9FF);
  static const Color softLavenderInk = Color(0xFF564799);
  static const Color softMint = Color(0xFFDDF5E9);
  static const Color softMintInk = Color(0xFF1E7B54);
  static const Color softPeach = Color(0xFFFFF0E5);
  static const Color softPeachInk = Color(0xFFB25D22);
  static const Color softRose = Color(0xFFFCE8EC);
  static const Color softRoseInk = Color(0xFFB83B48);

  // Typography
  static const Color textPrimary = Color(0xFF202A3A);
  static const Color textSecondary = Color(0xFF697589);
  static const Color textMuted = Color(0xFF929BAD);
  static const Color textDisabled = Color(0xFFB6BECA);

  // Neumorphic shadows and subtle borders
  static const Color highlightWhite = Color(0xFFFFFFFF);
  static const Color shadowSoft = Color(0xFFD7DEE9);
  static const Color borderSubtle = Color(0xFFE6ECF4);
  static const Color borderStrong = Color(0xFFC5CFDF);

  // Status colors
  static const Color success = Color(0xFF279B69);
  static const Color warning = Color(0xFFD99436);
  static const Color error = Color(0xFFD95763);
  static const Color info = Color(0xFF4778E8);
}

/// Centralized Dark Soft Neumorphic color tokens built on layered slate-charcoal
/// surfaces with subtle highlights, soft shadows, and cobalt accents.
abstract final class AppDarkPalette {
  // Primary surfaces (layered charcoal/slate, never pure black)
  static const Color mainBackground = Color(0xFF181E29);
  static const Color surfacePrimary = Color(0xFF212938);
  static const Color surfaceSecondary = Color(0xFF273142);
  static const Color surfaceRecessed = Color(0xFF131822);

  // Primary accent
  static const Color accentPrimary = Color(0xFF5B8BF5);
  static const Color accentInk = Color(0xFF93B8FF);
  static const Color accentSoft = Color(0xFF223252);

  // Supporting dark pastel accents
  static const Color softLavender = Color(0xFF2B2745);
  static const Color softLavenderInk = Color(0xFFC4B8FF);
  static const Color softMint = Color(0xFF1A352D);
  static const Color softMintInk = Color(0xFF6EE7B7);
  static const Color softPeach = Color(0xFF38281D);
  static const Color softPeachInk = Color(0xFFFDBA74);
  static const Color softRose = Color(0xFF3A2028);
  static const Color softRoseInk = Color(0xFFFDA4AF);

  // Typography
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecondary = Color(0xFFA8B3C5);
  static const Color textMuted = Color(0xFF7B879B);
  static const Color textDisabled = Color(0xFF556073);

  // Neumorphic shadows and subtle borders
  static const Color highlightSlate = Color(0xFF2D374B);
  static const Color shadowDeep = Color(0xFF0E131B);
  static const Color borderSubtle = Color(0xFF2E384B);
  static const Color borderStrong = Color(0xFF45526B);
}

/// Shared spacing, sizing, and corner radius tokens for the Soft Neumorphic
/// design system.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;

  static const double minTouchTarget = 44;
  static const double maxContentWidth = 680;
  static const double radiusSm = 10;
  static const double radiusMd = 16;
  static const double radiusLg = 20;
  static const double radiusXl = 24;
}

/// High-contrast semantic status colors aligned with the Light Soft Neumorphic
/// palette.
abstract final class AppStatusColors {
  static const Color synced = AppPalette.softMintInk;
  static const Color syncedBackground = AppPalette.softMint;

  static const Color localOnly = Color(0xFF4C586E);
  static const Color localOnlyBackground = AppPalette.surfaceRecessed;

  static const Color pending = Color(0xFFA86314);
  static const Color pendingBackground = AppPalette.softPeach;

  static const Color inFlight = AppPalette.accentDeep;
  static const Color inFlightBackground = AppPalette.accentSoft;

  static const Color failed = AppPalette.softRoseInk;
  static const Color failedBackground = AppPalette.softRose;
}

/// High-contrast color pair for deterministic avatar initials.
class AvatarColorPair {
  const AvatarColorPair({required this.background, required this.foreground});

  final Color background;
  final Color foreground;
}

/// Theme-aware Soft Neumorphic surface, shadow, and semantic tokens accessible
/// anywhere via `NeumorphicColors.of(context)`.
class NeumorphicColors extends ThemeExtension<NeumorphicColors> {
  const NeumorphicColors({
    required this.mainBackground,
    required this.surfacePrimary,
    required this.surfaceSecondary,
    required this.surfaceRecessed,
    required this.highlightShadow,
    required this.softShadow,
    required this.recessedInnerHighlight,
    required this.recessedInnerShadow,
    required this.borderSubtle,
    required this.accentPrimary,
    required this.accentInk,
    required this.accentSoft,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.lavenderBg,
    required this.lavenderInk,
    required this.mintBg,
    required this.mintInk,
    required this.peachBg,
    required this.peachInk,
    required this.roseBg,
    required this.roseInk,
    required this.synced,
    required this.syncedBg,
    required this.localOnly,
    required this.localOnlyBg,
    required this.pending,
    required this.pendingBg,
    required this.inFlight,
    required this.inFlightBg,
    required this.failed,
    required this.failedBg,
    required this.avatarPalette,
  });

  final Color mainBackground;
  final Color surfacePrimary;
  final Color surfaceSecondary;
  final Color surfaceRecessed;
  final Color highlightShadow;
  final Color softShadow;
  final Color recessedInnerHighlight;
  final Color recessedInnerShadow;
  final Color borderSubtle;
  final Color accentPrimary;
  final Color accentInk;
  final Color accentSoft;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color lavenderBg;
  final Color lavenderInk;
  final Color mintBg;
  final Color mintInk;
  final Color peachBg;
  final Color peachInk;
  final Color roseBg;
  final Color roseInk;
  final Color synced;
  final Color syncedBg;
  final Color localOnly;
  final Color localOnlyBg;
  final Color pending;
  final Color pendingBg;
  final Color inFlight;
  final Color inFlightBg;
  final Color failed;
  final Color failedBg;
  final List<AvatarColorPair> avatarPalette;

  static const NeumorphicColors light = NeumorphicColors(
    mainBackground: AppPalette.mainBackground,
    surfacePrimary: AppPalette.surfacePrimary,
    surfaceSecondary: AppPalette.surfaceSecondary,
    surfaceRecessed: AppPalette.surfaceRecessed,
    highlightShadow: Color(0xE6FFFFFF),
    softShadow: Color(0x99D7DEE9),
    recessedInnerHighlight: Color(0xB3FFFFFF),
    recessedInnerShadow: AppPalette.shadowSoft,
    borderSubtle: AppPalette.borderSubtle,
    accentPrimary: AppPalette.accentPrimary,
    accentInk: AppPalette.accentDeep,
    accentSoft: AppPalette.accentSoft,
    textPrimary: AppPalette.textPrimary,
    textSecondary: AppPalette.textSecondary,
    textMuted: AppPalette.textMuted,
    lavenderBg: AppPalette.softLavender,
    lavenderInk: AppPalette.softLavenderInk,
    mintBg: AppPalette.softMint,
    mintInk: AppPalette.softMintInk,
    peachBg: AppPalette.softPeach,
    peachInk: AppPalette.softPeachInk,
    roseBg: AppPalette.softRose,
    roseInk: AppPalette.softRoseInk,
    synced: AppStatusColors.synced,
    syncedBg: AppStatusColors.syncedBackground,
    localOnly: AppStatusColors.localOnly,
    localOnlyBg: AppStatusColors.localOnlyBackground,
    pending: AppStatusColors.pending,
    pendingBg: AppStatusColors.pendingBackground,
    inFlight: AppStatusColors.inFlight,
    inFlightBg: AppStatusColors.inFlightBackground,
    failed: AppStatusColors.failed,
    failedBg: AppStatusColors.failedBackground,
    avatarPalette: [
      AvatarColorPair(
        background: AppPalette.accentSoft,
        foreground: AppPalette.accentDeep,
      ),
      AvatarColorPair(
        background: AppPalette.softMint,
        foreground: AppPalette.softMintInk,
      ),
      AvatarColorPair(
        background: AppPalette.softLavender,
        foreground: AppPalette.softLavenderInk,
      ),
      AvatarColorPair(
        background: AppPalette.surfaceRecessed,
        foreground: AppPalette.textPrimary,
      ),
      AvatarColorPair(
        background: AppPalette.softPeach,
        foreground: AppPalette.softPeachInk,
      ),
    ],
  );

  static const NeumorphicColors dark = NeumorphicColors(
    mainBackground: AppDarkPalette.mainBackground,
    surfacePrimary: AppDarkPalette.surfacePrimary,
    surfaceSecondary: AppDarkPalette.surfaceSecondary,
    surfaceRecessed: AppDarkPalette.surfaceRecessed,
    highlightShadow: Color(0x662D374B),
    softShadow: Color(0xAA0E131B),
    recessedInnerHighlight: Color(0x282D374B),
    recessedInnerShadow: AppDarkPalette.shadowDeep,
    borderSubtle: AppDarkPalette.borderSubtle,
    accentPrimary: AppDarkPalette.accentPrimary,
    accentInk: AppDarkPalette.accentInk,
    accentSoft: AppDarkPalette.accentSoft,
    textPrimary: AppDarkPalette.textPrimary,
    textSecondary: AppDarkPalette.textSecondary,
    textMuted: AppDarkPalette.textMuted,
    lavenderBg: AppDarkPalette.softLavender,
    lavenderInk: AppDarkPalette.softLavenderInk,
    mintBg: AppDarkPalette.softMint,
    mintInk: AppDarkPalette.softMintInk,
    peachBg: AppDarkPalette.softPeach,
    peachInk: AppDarkPalette.softPeachInk,
    roseBg: AppDarkPalette.softRose,
    roseInk: AppDarkPalette.softRoseInk,
    synced: AppDarkPalette.softMintInk,
    syncedBg: AppDarkPalette.softMint,
    localOnly: AppDarkPalette.textSecondary,
    localOnlyBg: AppDarkPalette.surfaceSecondary,
    pending: AppDarkPalette.softPeachInk,
    pendingBg: AppDarkPalette.softPeach,
    inFlight: AppDarkPalette.accentInk,
    inFlightBg: AppDarkPalette.accentSoft,
    failed: AppDarkPalette.softRoseInk,
    failedBg: AppDarkPalette.softRose,
    avatarPalette: [
      AvatarColorPair(
        background: AppDarkPalette.accentSoft,
        foreground: AppDarkPalette.accentInk,
      ),
      AvatarColorPair(
        background: AppDarkPalette.softMint,
        foreground: AppDarkPalette.softMintInk,
      ),
      AvatarColorPair(
        background: AppDarkPalette.softLavender,
        foreground: AppDarkPalette.softLavenderInk,
      ),
      AvatarColorPair(
        background: AppDarkPalette.surfaceSecondary,
        foreground: AppDarkPalette.textPrimary,
      ),
      AvatarColorPair(
        background: AppDarkPalette.softPeach,
        foreground: AppDarkPalette.softPeachInk,
      ),
    ],
  );

  /// Returns the active [NeumorphicColors] from [context], falling back to
  /// brightness-appropriate defaults if no extension is attached.
  static NeumorphicColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<NeumorphicColors>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  @override
  NeumorphicColors copyWith({
    Color? mainBackground,
    Color? surfacePrimary,
    Color? surfaceSecondary,
    Color? surfaceRecessed,
    Color? highlightShadow,
    Color? softShadow,
    Color? recessedInnerHighlight,
    Color? recessedInnerShadow,
    Color? borderSubtle,
    Color? accentPrimary,
    Color? accentInk,
    Color? accentSoft,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? lavenderBg,
    Color? lavenderInk,
    Color? mintBg,
    Color? mintInk,
    Color? peachBg,
    Color? peachInk,
    Color? roseBg,
    Color? roseInk,
    Color? synced,
    Color? syncedBg,
    Color? localOnly,
    Color? localOnlyBg,
    Color? pending,
    Color? pendingBg,
    Color? inFlight,
    Color? inFlightBg,
    Color? failed,
    Color? failedBg,
    List<AvatarColorPair>? avatarPalette,
  }) {
    return NeumorphicColors(
      mainBackground: mainBackground ?? this.mainBackground,
      surfacePrimary: surfacePrimary ?? this.surfacePrimary,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      surfaceRecessed: surfaceRecessed ?? this.surfaceRecessed,
      highlightShadow: highlightShadow ?? this.highlightShadow,
      softShadow: softShadow ?? this.softShadow,
      recessedInnerHighlight:
          recessedInnerHighlight ?? this.recessedInnerHighlight,
      recessedInnerShadow: recessedInnerShadow ?? this.recessedInnerShadow,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentInk: accentInk ?? this.accentInk,
      accentSoft: accentSoft ?? this.accentSoft,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      lavenderBg: lavenderBg ?? this.lavenderBg,
      lavenderInk: lavenderInk ?? this.lavenderInk,
      mintBg: mintBg ?? this.mintBg,
      mintInk: mintInk ?? this.mintInk,
      peachBg: peachBg ?? this.peachBg,
      peachInk: peachInk ?? this.peachInk,
      roseBg: roseBg ?? this.roseBg,
      roseInk: roseInk ?? this.roseInk,
      synced: synced ?? this.synced,
      syncedBg: syncedBg ?? this.syncedBg,
      localOnly: localOnly ?? this.localOnly,
      localOnlyBg: localOnlyBg ?? this.localOnlyBg,
      pending: pending ?? this.pending,
      pendingBg: pendingBg ?? this.pendingBg,
      inFlight: inFlight ?? this.inFlight,
      inFlightBg: inFlightBg ?? this.inFlightBg,
      failed: failed ?? this.failed,
      failedBg: failedBg ?? this.failedBg,
      avatarPalette: avatarPalette ?? this.avatarPalette,
    );
  }

  @override
  NeumorphicColors lerp(ThemeExtension<NeumorphicColors>? other, double t) {
    if (other is! NeumorphicColors) {
      return this;
    }
    return NeumorphicColors(
      mainBackground: Color.lerp(mainBackground, other.mainBackground, t)!,
      surfacePrimary: Color.lerp(surfacePrimary, other.surfacePrimary, t)!,
      surfaceSecondary: Color.lerp(
        surfaceSecondary,
        other.surfaceSecondary,
        t,
      )!,
      surfaceRecessed: Color.lerp(surfaceRecessed, other.surfaceRecessed, t)!,
      highlightShadow: Color.lerp(highlightShadow, other.highlightShadow, t)!,
      softShadow: Color.lerp(softShadow, other.softShadow, t)!,
      recessedInnerHighlight: Color.lerp(
        recessedInnerHighlight,
        other.recessedInnerHighlight,
        t,
      )!,
      recessedInnerShadow: Color.lerp(
        recessedInnerShadow,
        other.recessedInnerShadow,
        t,
      )!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentInk: Color.lerp(accentInk, other.accentInk, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      lavenderBg: Color.lerp(lavenderBg, other.lavenderBg, t)!,
      lavenderInk: Color.lerp(lavenderInk, other.lavenderInk, t)!,
      mintBg: Color.lerp(mintBg, other.mintBg, t)!,
      mintInk: Color.lerp(mintInk, other.mintInk, t)!,
      peachBg: Color.lerp(peachBg, other.peachBg, t)!,
      peachInk: Color.lerp(peachInk, other.peachInk, t)!,
      roseBg: Color.lerp(roseBg, other.roseBg, t)!,
      roseInk: Color.lerp(roseInk, other.roseInk, t)!,
      synced: Color.lerp(synced, other.synced, t)!,
      syncedBg: Color.lerp(syncedBg, other.syncedBg, t)!,
      localOnly: Color.lerp(localOnly, other.localOnly, t)!,
      localOnlyBg: Color.lerp(localOnlyBg, other.localOnlyBg, t)!,
      pending: Color.lerp(pending, other.pending, t)!,
      pendingBg: Color.lerp(pendingBg, other.pendingBg, t)!,
      inFlight: Color.lerp(inFlight, other.inFlight, t)!,
      inFlightBg: Color.lerp(inFlightBg, other.inFlightBg, t)!,
      failed: Color.lerp(failed, other.failed, t)!,
      failedBg: Color.lerp(failedBg, other.failedBg, t)!,
      avatarPalette: t < 0.5 ? avatarPalette : other.avatarPalette,
    );
  }
}

/// Centralized Material 3 theme configuration using the Soft Neumorphic
/// design system in both light and dark modes.
abstract final class AppTheme {
  static ThemeData get light {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: AppPalette.accentPrimary,
      brightness: Brightness.light,
    );
    final colorScheme = baseScheme.copyWith(
      primary: AppPalette.accentPrimary,
      onPrimary: AppPalette.surfacePrimary,
      primaryContainer: AppPalette.accentSoft,
      onPrimaryContainer: AppPalette.accentDeep,
      surface: AppPalette.mainBackground,
      surfaceContainerLowest: AppPalette.surfacePrimary,
      surfaceContainerLow: AppPalette.surfaceSecondary,
      surfaceContainer: AppPalette.surfaceRecessed,
      onSurface: AppPalette.textPrimary,
      onSurfaceVariant: AppPalette.textSecondary,
      outline: AppPalette.borderStrong,
      outlineVariant: AppPalette.borderSubtle,
      error: AppPalette.error,
      onError: AppPalette.surfacePrimary,
    );

    const minButtonSize = Size(
      AppSpacing.minTouchTarget,
      AppSpacing.minTouchTarget,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.mainBackground,
      extensions: const [NeumorphicColors.light],
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: AppPalette.mainBackground,
        foregroundColor: AppPalette.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: AppPalette.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppPalette.surfacePrimary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppPalette.borderSubtle),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: AppPalette.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: const ListTileThemeData(
        minVerticalPadding: AppSpacing.md,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.surfaceRecessed,
        hintStyle: const TextStyle(color: AppPalette.textMuted),
        labelStyle: const TextStyle(
          color: AppPalette.textSecondary,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelStyle: const TextStyle(
          color: AppPalette.accentDeep,
          fontWeight: FontWeight.w600,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md + 2,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppPalette.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppPalette.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(
            color: AppPalette.accentPrimary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppStatusColors.failed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(
            color: AppStatusColors.failed,
            width: 1.5,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppPalette.borderSubtle),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppPalette.textPrimary,
        contentTextStyle: const TextStyle(
          color: AppPalette.surfacePrimary,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: AppPalette.accentSoft,
        elevation: 4,
        insetPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppPalette.surfacePrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          side: const BorderSide(color: AppPalette.borderSubtle),
        ),
        titleTextStyle: const TextStyle(
          color: AppPalette.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        contentTextStyle: const TextStyle(
          color: AppPalette.textSecondary,
          fontSize: 14,
          height: 1.45,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppPalette.accentPrimary,
        foregroundColor: AppPalette.surfacePrimary,
        elevation: 3,
        highlightElevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: minButtonSize,
          backgroundColor: AppPalette.accentPrimary,
          foregroundColor: AppPalette.surfacePrimary,
          disabledBackgroundColor: AppPalette.surfaceSecondary,
          disabledForegroundColor: AppPalette.textDisabled,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minButtonSize,
          backgroundColor: AppPalette.surfacePrimary,
          foregroundColor: AppPalette.textPrimary,
          disabledForegroundColor: AppPalette.textDisabled,
          side: const BorderSide(color: AppPalette.borderSubtle),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: minButtonSize,
          foregroundColor: AppPalette.accentDeep,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: minButtonSize,
          foregroundColor: AppPalette.textPrimary,
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: AppPalette.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.35,
          height: 1.25,
        ),
        titleLarge: TextStyle(
          color: AppPalette.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          height: 1.3,
        ),
        titleMedium: TextStyle(
          color: AppPalette.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.1,
          height: 1.35,
        ),
        bodyLarge: TextStyle(
          color: AppPalette.textPrimary,
          fontSize: 15,
          height: 1.45,
        ),
        bodyMedium: TextStyle(
          color: AppPalette.textSecondary,
          fontSize: 13.5,
          height: 1.45,
        ),
        labelLarge: TextStyle(
          color: AppPalette.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        labelMedium: TextStyle(
          color: AppPalette.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        labelSmall: TextStyle(
          color: AppPalette.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static ThemeData get dark {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: AppDarkPalette.accentPrimary,
      brightness: Brightness.dark,
    );
    final colorScheme = baseScheme.copyWith(
      primary: AppDarkPalette.accentPrimary,
      onPrimary: AppDarkPalette.textPrimary,
      primaryContainer: AppDarkPalette.accentSoft,
      onPrimaryContainer: AppDarkPalette.accentInk,
      surface: AppDarkPalette.mainBackground,
      surfaceContainerLowest: AppDarkPalette.surfacePrimary,
      surfaceContainerLow: AppDarkPalette.surfaceSecondary,
      surfaceContainer: AppDarkPalette.surfaceRecessed,
      onSurface: AppDarkPalette.textPrimary,
      onSurfaceVariant: AppDarkPalette.textSecondary,
      outline: AppDarkPalette.borderStrong,
      outlineVariant: AppDarkPalette.borderSubtle,
      error: AppDarkPalette.softRoseInk,
      onError: AppDarkPalette.mainBackground,
    );

    const minButtonSize = Size(
      AppSpacing.minTouchTarget,
      AppSpacing.minTouchTarget,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppDarkPalette.mainBackground,
      extensions: const [NeumorphicColors.dark],
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        backgroundColor: AppDarkPalette.mainBackground,
        foregroundColor: AppDarkPalette.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: AppDarkPalette.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppDarkPalette.surfacePrimary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppDarkPalette.borderSubtle),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: AppDarkPalette.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: const ListTileThemeData(
        minVerticalPadding: AppSpacing.md,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppDarkPalette.surfaceRecessed,
        hintStyle: const TextStyle(color: AppDarkPalette.textMuted),
        labelStyle: const TextStyle(
          color: AppDarkPalette.textSecondary,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelStyle: const TextStyle(
          color: AppDarkPalette.accentInk,
          fontWeight: FontWeight.w600,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md + 2,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppDarkPalette.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppDarkPalette.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(
            color: AppDarkPalette.accentPrimary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppDarkPalette.softRoseInk),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(
            color: AppDarkPalette.softRoseInk,
            width: 1.5,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppDarkPalette.borderSubtle),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppDarkPalette.surfaceSecondary,
        contentTextStyle: const TextStyle(
          color: AppDarkPalette.textPrimary,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: AppDarkPalette.accentInk,
        elevation: 4,
        insetPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppDarkPalette.borderSubtle),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppDarkPalette.surfacePrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          side: const BorderSide(color: AppDarkPalette.borderSubtle),
        ),
        titleTextStyle: const TextStyle(
          color: AppDarkPalette.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        contentTextStyle: const TextStyle(
          color: AppDarkPalette.textSecondary,
          fontSize: 14,
          height: 1.45,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppDarkPalette.accentPrimary,
        foregroundColor: AppDarkPalette.textPrimary,
        elevation: 3,
        highlightElevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: minButtonSize,
          backgroundColor: AppDarkPalette.accentPrimary,
          foregroundColor: AppDarkPalette.textPrimary,
          disabledBackgroundColor: AppDarkPalette.surfaceSecondary,
          disabledForegroundColor: AppDarkPalette.textDisabled,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: minButtonSize,
          backgroundColor: AppDarkPalette.surfacePrimary,
          foregroundColor: AppDarkPalette.textPrimary,
          disabledForegroundColor: AppDarkPalette.textDisabled,
          side: const BorderSide(color: AppDarkPalette.borderSubtle),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: minButtonSize,
          foregroundColor: AppDarkPalette.accentInk,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: minButtonSize,
          foregroundColor: AppDarkPalette.textPrimary,
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: AppDarkPalette.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.35,
          height: 1.25,
        ),
        titleLarge: TextStyle(
          color: AppDarkPalette.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          height: 1.3,
        ),
        titleMedium: TextStyle(
          color: AppDarkPalette.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.1,
          height: 1.35,
        ),
        bodyLarge: TextStyle(
          color: AppDarkPalette.textPrimary,
          fontSize: 15,
          height: 1.45,
        ),
        bodyMedium: TextStyle(
          color: AppDarkPalette.textSecondary,
          fontSize: 13.5,
          height: 1.45,
        ),
        labelLarge: TextStyle(
          color: AppDarkPalette.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        labelMedium: TextStyle(
          color: AppDarkPalette.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        labelSmall: TextStyle(
          color: AppDarkPalette.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
