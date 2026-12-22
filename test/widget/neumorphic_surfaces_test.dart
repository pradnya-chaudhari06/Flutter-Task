import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/presentation/widgets/neumorphic_surfaces.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget wrap(
    Widget child, {
    bool disableAnimations = false,
    double textScaleFactor = 1.0,
  }) {
    return MaterialApp(
      theme: AppTheme.light,
      home: MediaQuery(
        data: MediaQueryData(
          disableAnimations: disableAnimations,
          textScaler: TextScaler.linear(textScaleFactor),
        ),
        child: Scaffold(body: Center(child: child)),
      ),
    );
  }

  group('NeumorphicSurface', () {
    testWidgets('renders raised and recessed surfaces and handles taps', (
      WidgetTester tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              NeumorphicSurface(
                style: NeumorphicStyle.raised,
                padding: const EdgeInsets.all(AppSpacing.md),
                onTap: () => tapped = true,
                child: const Text('Raised card'),
              ),
              const SizedBox(height: AppSpacing.md),
              const NeumorphicSurface(
                style: NeumorphicStyle.recessed,
                padding: EdgeInsets.all(AppSpacing.md),
                child: Text('Recessed well'),
              ),
            ],
          ),
        ),
      );

      expect(find.text('Raised card'), findsOneWidget);
      expect(find.text('Recessed well'), findsOneWidget);

      await tester.tap(find.text('Raised card'));
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
    });

    testWidgets('respects disableAnimations and 2.0x text scale on 320px', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        wrap(
          const Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: NeumorphicSurface(
              style: NeumorphicStyle.raised,
              padding: EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  NeumorphicIconWell(icon: Icons.person_outline),
                  SizedBox(width: AppSpacing.md),
                  Expanded(child: Text('Accessible Soft Neumorphic Card')),
                ],
              ),
            ),
          ),
          disableAnimations: true,
          textScaleFactor: 2.0,
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byIcon(Icons.person_outline), findsOneWidget);
    });
  });
}
