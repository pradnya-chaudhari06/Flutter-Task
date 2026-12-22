import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppTheme', () {
    test(
      'configures light Soft Neumorphic colors and input focusedErrorBorder',
      () {
        final theme = AppTheme.light;

        expect(theme.useMaterial3, isTrue);
        expect(theme.brightness, Brightness.light);
        expect(theme.colorScheme.primary, AppPalette.accentPrimary);
        expect(theme.scaffoldBackgroundColor, AppPalette.mainBackground);
        expect(
          theme.inputDecorationTheme.fillColor,
          AppPalette.surfaceRecessed,
        );
        expect(theme.extension<NeumorphicColors>(), NeumorphicColors.light);

        final focusedError = theme.inputDecorationTheme.focusedErrorBorder;
        expect(focusedError, isA<OutlineInputBorder>());
        final outline = focusedError! as OutlineInputBorder;
        expect(outline.borderSide.color, AppStatusColors.failed);
        expect(outline.borderSide.width, 1.5);
        expect(
          outline.borderRadius,
          BorderRadius.circular(AppSpacing.radiusMd),
        );
      },
    );

    test(
      'configures dark Soft Neumorphic slate palette, contrast, and extension',
      () {
        final theme = AppTheme.dark;

        expect(theme.useMaterial3, isTrue);
        expect(theme.brightness, Brightness.dark);
        expect(theme.colorScheme.primary, AppDarkPalette.accentPrimary);
        expect(theme.scaffoldBackgroundColor, AppDarkPalette.mainBackground);
        expect(
          theme.inputDecorationTheme.fillColor,
          AppDarkPalette.surfaceRecessed,
        );
        expect(
          theme.dialogTheme.backgroundColor,
          AppDarkPalette.surfacePrimary,
        );
        expect(theme.extension<NeumorphicColors>(), NeumorphicColors.dark);

        final focusedError = theme.inputDecorationTheme.focusedErrorBorder;
        expect(focusedError, isA<OutlineInputBorder>());
        final outline = focusedError! as OutlineInputBorder;
        expect(outline.borderSide.color, AppDarkPalette.softRoseInk);
        expect(outline.borderSide.width, 1.5);
      },
    );

    test('configures floating snackBarTheme, dialogTheme, and FAB theme', () {
      final theme = AppTheme.light;

      expect(theme.snackBarTheme.behavior, SnackBarBehavior.floating);
      expect(
        theme.snackBarTheme.shape,
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      );

      expect(theme.dialogTheme.backgroundColor, AppPalette.surfacePrimary);
      expect(
        theme.dialogTheme.shape,
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
          side: const BorderSide(color: AppPalette.borderSubtle),
        ),
      );

      expect(
        theme.floatingActionButtonTheme.backgroundColor,
        AppPalette.accentPrimary,
      );
      expect(
        theme.floatingActionButtonTheme.foregroundColor,
        AppPalette.surfacePrimary,
      );
    });
  });
}
