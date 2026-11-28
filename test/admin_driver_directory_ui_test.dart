import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movik_connect/backend/backend_locator.dart';
import 'package:movik_connect/backend/models/driver_profile_v2.dart';
import 'package:movik_connect/backend/repositories/driver_repository.dart';
import 'package:movik_connect/models/enums.dart';
import 'package:movik_connect/providers/firebase_auth_provider.dart';
import 'package:movik_connect/providers/locale_provider.dart';
import 'package:movik_connect/screens/dashboard/admin/drivers/admin_drivers_list_screen.dart';
import 'package:movik_connect/screens/dashboard/admin/drivers/admin_driver_presence_card.dart';

class Drivers implements DriverRepository {
  @override
  Stream<List<DriverProfileV2>> watchDriversByStatus(
    DriverStatus? status, {
    int limit = 50,
  }) => Stream.value([
    for (final city in ['Granby', 'Montréal'])
      DriverProfileV2(
        uid: city,
        fullName: 'Chauffeur $city',
        city: city,
        status: DriverStatus.approved,
        // Granby has tapped GO; Montréal has not.
        onlineStatus: city == 'Granby'
            ? DriverOnlineStatus.online
            : DriverOnlineStatus.offline,
        serviceRadiusKm: 40,
        acceptedVehicleCategories: const [],
        acceptedItemCategoryKeys: const [],
        createdAt: DateTime(2026),
      ),
  ]);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => BackendLocator.driverRepositoryOverride = null);
  testWidgets(
    'connected card remains navigable by keyboard without presence data',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) =>
                const Scaffold(body: AdminDriverPresenceCard(locale: 'fr')),
          ),
          GoRoute(
            path: '/fr/admin/chauffeurs',
            builder: (_, state) => Scaffold(body: Text(state.uri.toString())),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pump();
      expect(find.text('—'), findsOneWidget);
      expect(find.text('Chauffeurs en service'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      // 2026-11-28: the card counts drivers on duty and opens that filter.
      expect(find.text('Chauffeurs en service'), findsNothing);
      expect(
        find.text('/fr/admin/chauffeurs?filter=in_service'),
        findsOneWidget,
      );
    },
  );
  for (final width in [375.0, 1440.0]) {
    testWidgets('directory city search and unknown presence $width at 200%', (
      tester,
    ) async {
      BackendLocator.driverRepositoryOverride = Drivers();
      tester.view.physicalSize = Size(width, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final auth = FirebaseAuthProvider(backendConfigured: false)
        ..debugForceSignedIn = true;
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => LocaleProvider()),
            ChangeNotifierProvider<FirebaseAuthProvider>.value(value: auth),
          ],
          child: MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(textScaler: TextScaler.linear(2)),
              child: const Scaffold(
                body: AdminDriversListScreen(initialFilter: 'all'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.enterText(
        find.byKey(const Key('driver-city-search')),
        'montreal',
      );
      await tester.pumpAndSettle();
      expect(find.text('Chauffeur Montréal'), findsOneWidget);
      expect(find.text('Chauffeur Granby'), findsNothing);
      // The duty state comes from the driver record, not from presence.
      expect(
        tester.widget<Text>(find.byKey(const ValueKey('driver-duty-Montréal'))).data,
        'Hors service',
      );
      final offline = find.widgetWithText(ChoiceChip, 'Application fermée');
      await tester.ensureVisible(offline);
      await tester.tap(offline);
      await tester.pumpAndSettle();
      expect(find.text('Chauffeur Montréal'), findsNothing);
      expect(find.textContaining('Présence indisponible'), findsOneWidget);
      expect(find.widgetWithText(ChoiceChip, 'Hors ligne'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  // 2026-11-28 — "no driver can connect": a driver on duty with the phone in
  // a pocket sends no presence signal and was listed as offline.
  testWidgets('on-duty filter lists drivers who tapped GO without presence', (
    tester,
  ) async {
    BackendLocator.driverRepositoryOverride = Drivers();
    tester.view.physicalSize = const Size(1440, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final auth = FirebaseAuthProvider(backendConfigured: false)
      ..debugForceSignedIn = true;
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LocaleProvider()),
          ChangeNotifierProvider<FirebaseAuthProvider>.value(value: auth),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: AdminDriversListScreen(initialFilter: 'in_service'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Chauffeur Granby'), findsOneWidget);
    expect(find.text('Chauffeur Montréal'), findsNothing);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('driver-duty-Granby'))).data,
      'En service',
    );
    expect(tester.takeException(), isNull);
  });

  test('on duty means approved and not off duty', () {
    DriverProfileV2 driver(DriverStatus status, DriverOnlineStatus online) =>
        DriverProfileV2(
          uid: 'd',
          fullName: 'D',
          city: 'Granby',
          status: status,
          onlineStatus: online,
          serviceRadiusKm: 40,
          acceptedVehicleCategories: const [],
          acceptedItemCategoryKeys: const [],
          createdAt: DateTime(2026),
        );
    expect(isDriverOnDuty(driver(DriverStatus.approved, DriverOnlineStatus.online)), isTrue);
    expect(isDriverOnDuty(driver(DriverStatus.approved, DriverOnlineStatus.onMission)), isTrue);
    expect(isDriverOnDuty(driver(DriverStatus.approved, DriverOnlineStatus.offline)), isFalse);
    expect(isDriverOnDuty(driver(DriverStatus.suspended, DriverOnlineStatus.online)), isFalse);
  });
}
