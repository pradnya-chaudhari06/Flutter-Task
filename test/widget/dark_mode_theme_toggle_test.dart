import 'dart:async';

import 'package:contacts_manager/app/app.dart';
import 'package:contacts_manager/app/providers.dart';
import 'package:contacts_manager/app/theme/app_theme.dart';
import 'package:contacts_manager/app/theme/theme_mode_controller.dart';
import 'package:contacts_manager/core/constants/app_constants.dart';
import 'package:contacts_manager/core/errors/result.dart';
import 'package:contacts_manager/core/network/connectivity_service.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:contacts_manager/domain/entities/pagination_state.dart';
import 'package:contacts_manager/domain/entities/sync_operation.dart';
import 'package:contacts_manager/domain/repositories/contact_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockContactRepository extends Mock implements ContactRepository {}

class _MockSyncRepository extends Mock implements SyncRepository {}

class _MockConnectivityService extends Mock implements ConnectivityService {}

class _InMemoryThemeStore implements ThemePreferenceStore {
  ThemeMode? saved;

  @override
  Future<ThemeMode?> loadThemeMode() async => saved;

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    saved = mode;
  }
}

void main() {
  testWidgets(
    'ContactsListScreen theme toggle switches immediately to dark mode and renders detail/form in dark mode',
    (WidgetTester tester) async {
      final mockContactRepo = _MockContactRepository();
      final mockSyncRepo = _MockSyncRepository();
      final mockConnectivity = _MockConnectivityService();
      final themeStore = _InMemoryThemeStore();
      final contactsController = StreamController<List<Contact>>.broadcast();
      final connectivityController = StreamController<bool>.broadcast();
      addTearDown(contactsController.close);
      addTearDown(connectivityController.close);

      final now = DateTime.utc(2026, 12, 22);
      final sampleContact = Contact(
        localId: 'uuid-dark-1',
        remoteId: 1,
        firstName: 'Elena',
        lastName: 'Rostova',
        email: 'elena@example.com',
        phone: '+1 555-0199',
        syncStatus: SyncStatus.synced,
        origin: ContactOrigin.remote,
        createdAt: now,
        updatedAt: now,
      );

      when(
        () => mockContactRepo.watchContacts(query: any(named: 'query')),
      ).thenAnswer((_) => contactsController.stream);
      when(
        () => mockContactRepo.searchRemoteAndCache(any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockContactRepo.watchContactById('uuid-dark-1'),
      ).thenAnswer((_) => Stream.value(sampleContact));
      when(
        () => mockContactRepo.refreshFirstPage(
          limit: AppConstants.defaultPageSize,
        ),
      ).thenAnswer(
        (_) async => const Success(
          PageFetchInfo(
            fetchedCount: 1,
            totalRemote: 1,
            nextSkip: 1,
            hasMore: false,
          ),
        ),
      );
      when(
        () => mockSyncRepo.syncPendingOperations(
          ignoreBackoff: any(named: 'ignoreBackoff'),
        ),
      ).thenAnswer(
        (_) async => const SyncRunSummary(
          attemptedCount: 0,
          succeededCount: 0,
          failedCount: 0,
          skippedBackoffCount: 0,
          abortedDueToNetwork: false,
        ),
      );
      when(
        () => mockConnectivity.hasNetworkTransport(),
      ).thenAnswer((_) async => true);
      when(
        () => mockConnectivity.onConnectivityChanged,
      ).thenAnswer((_) => connectivityController.stream);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            contactRepositoryProvider.overrideWithValue(mockContactRepo),
            syncRepositoryProvider.overrideWithValue(mockSyncRepo),
            connectivityServiceProvider.overrideWithValue(mockConnectivity),
            themePreferenceStoreProvider.overrideWithValue(themeStore),
          ],
          child: const ContactsManagerApp(),
        ),
      );
      contactsController.add([sampleContact]);
      await tester.pumpAndSettle();

      // Enter search text and verify toggling theme preserves it.
      await tester.enterText(find.byType(TextField), 'Elena');
      await tester.pump();

      // Initially light mode -> toggle shows dark mode icon.
      expect(find.byTooltip('Switch to dark mode'), findsOneWidget);
      expect(
        Scaffold.of(tester.element(find.text('Elena Rostova'))).mounted,
        isTrue,
      );

      await tester.tap(find.byTooltip('Switch to dark mode'));
      await tester.pumpAndSettle();

      expect(themeStore.saved, ThemeMode.dark);
      expect(find.byTooltip('Switch to light mode'), findsOneWidget);
      expect(find.text('Elena'), findsOneWidget);

      final listTheme = Theme.of(tester.element(find.text('Elena Rostova')));
      expect(listTheme.brightness, Brightness.dark);
      expect(listTheme.scaffoldBackgroundColor, AppDarkPalette.mainBackground);
      expect(find.text('Elena Rostova'), findsOneWidget);
      expect(find.text('elena@example.com'), findsOneWidget);

      // Navigate to Contact Detail and verify dark mode applies immediately.
      await tester.tap(find.text('Elena Rostova'));
      await tester.pumpAndSettle();
      final detailTheme = Theme.of(
        tester.element(find.text('Contact Details')),
      );
      expect(detailTheme.brightness, Brightness.dark);
      expect(find.text('Elena Rostova'), findsOneWidget);
      expect(find.byTooltip('Edit contact'), findsOneWidget);

      // Navigate to Edit Contact form and verify dark mode inputs render cleanly.
      await tester.tap(find.byTooltip('Edit contact'));
      await tester.pumpAndSettle();
      final formTheme = Theme.of(tester.element(find.text('Edit Contact')));
      expect(formTheme.brightness, Brightness.dark);
      expect(find.text('Save'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
