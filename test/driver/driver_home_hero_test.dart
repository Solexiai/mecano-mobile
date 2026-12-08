// Accueil chauffeur « style Uber » (2026-11-06) : le bouton GO suit l'état
// de service et le statut du dossier, et appelle la même bascule que le
// Switch de l'AppBar.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:movik_connect/backend/models/driver_profile_v2.dart';
import 'package:movik_connect/l10n/app_strings.dart';
import 'package:movik_connect/models/enums.dart';
import 'package:movik_connect/screens/dashboard/provider/widgets/driver_home_hero.dart';

import '../helpers/gps_offline_transport.dart';

DriverProfileV2 _profile({
  DriverStatus status = DriverStatus.approved,
  DriverOnlineStatus online = DriverOnlineStatus.offline,
  bool located = false,
  bool documentsValid = true,
  bool payoutsReady = true,
}) => DriverProfileV2(
  uid: 'driver-1',
  baseLat: located ? 45.4 : null,
  baseLng: located ? -72.73 : null,
  fullName: 'Chauffeur Test',
  city: 'Granby',
  status: status,
  serviceRadiusKm: 40,
  acceptedVehicleCategories: const [VehicleCategory.pickupTruck],
  acceptedItemCategoryKeys: const ['cat_furniture'],
  createdAt: DateTime(2026, 1, 1),
  onlineStatus: online,
  // Inscription terminée par défaut : documents validés, versements prêts.
  documentsAllValid: documentsValid,
  stripeConnectedAccountId: 'acct_ready',
  stripeConnectedAccountEnvironment: 'live',
  stripeChargesEnabled: payoutsReady,
  stripePayoutsEnabled: payoutsReady,
);

String _t(String key) => AppStrings.t(key, 'fr');

Future<List<bool>> _pump(
  WidgetTester tester, {
  required DriverProfileV2? profile,
  bool toggling = false,
  ll.LatLng? livePosition,
}) async {
  final calls = <bool>[];
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: DriverHomeHero(
          profile: profile,
          t: _t,
          toggling: toggling,
          onToggle: calls.add,
          livePosition: livePosition,
        ),
      ),
    ),
  );
  await tester.pump();
  return calls;
}

void main() {
  testWidgets('hors service + approuvé : GO actif, passe en service', (
    tester,
  ) async {
    final calls = await _pump(tester, profile: _profile());
    expect(find.text(_t('driver_home_offline_title')), findsOneWidget);
    expect(find.text(_t('driver_home_go')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('driver-home-go-button')));
    expect(calls, [true]);
  });

  testWidgets('dossier non approuvé : GO désactivé, explication affichée', (
    tester,
  ) async {
    final calls = await _pump(
      tester,
      profile: _profile(status: DriverStatus.pendingReview),
    );
    expect(find.text(_t('driver_home_not_approved_subtitle')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('driver-home-go-button')));
    expect(calls, isEmpty);
  });

  testWidgets('approuvé mais documents non validés : GO désactivé, on dit quoi faire', (
    tester,
  ) async {
    final calls = await _pump(tester, profile: _profile(documentsValid: false));
    expect(find.text(_t('driver_home_documents_subtitle')), findsOneWidget);
    expect(find.text(_t('driver_home_offline_subtitle')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('driver-home-go-button')));
    expect(calls, isEmpty);
  });

  testWidgets('approuvé mais versements non prêts : GO désactivé, on dit quoi faire', (
    tester,
  ) async {
    final calls = await _pump(tester, profile: _profile(payoutsReady: false));
    expect(find.text(_t('driver_home_payouts_subtitle')), findsOneWidget);
    expect(find.text(_t('driver_home_offline_subtitle')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('driver-home-go-button')));
    expect(calls, isEmpty);
  });

  testWidgets('en service sans inscription terminée : peut toujours passer hors service', (
    tester,
  ) async {
    final calls = await _pump(
      tester,
      profile: _profile(online: DriverOnlineStatus.online, payoutsReady: false),
    );
    await tester.tap(find.byKey(const ValueKey('driver-home-offline-button')));
    expect(calls, [false]);
  });

  testWidgets('en service : pilule « Passer hors service »', (tester) async {
    final calls = await _pump(
      tester,
      profile: _profile(online: DriverOnlineStatus.online),
    );
    expect(find.text(_t('driver_home_online_title')), findsOneWidget);
    expect(find.byKey(const ValueKey('driver-home-go-button')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('driver-home-offline-button')));
    expect(calls, [false]);
  });

  testWidgets('en mission : aucun bouton, message explicite', (tester) async {
    await _pump(tester, profile: _profile(online: DriverOnlineStatus.onMission));
    expect(find.text(_t('driver_home_on_mission_title')), findsOneWidget);
    expect(find.byKey(const ValueKey('driver-home-go-button')), findsNothing);
    expect(find.byKey(const ValueKey('driver-home-offline-button')), findsNothing);
  });

  testWidgets('bascule en cours : GO désactivé (sablier) et ignore le tap', (
    tester,
  ) async {
    final calls = await _pump(tester, profile: _profile(), toggling: true);
    expect(find.byKey(const ValueKey('driver-home-go-busy')), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.tap(find.byKey(const ValueKey('driver-home-go-button')));
    expect(calls, isEmpty);
  });

  // Les tuiles OpenStreetMap passent par le transport hors ligne des tests
  // (aucune requête réseau réelle), comme pour la carte du suivi GPS.
  offlineWidgetTest('adresse de base géolocalisée : carte de zone en fond, GO dessus', (
    tester,
  ) async {
    final calls = await _pump(tester, profile: _profile(located: true));
    expect(find.byKey(const ValueKey('driver-home-map')), findsOneWidget);
    expect(find.text(_t('driver_home_offline_title')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('driver-home-go-button')));
    expect(calls, [true]);
    expect(tester.takeException(), isNull);
  });

  // 2026-11-07 : point « Vous êtes ici » = dernière position GPS.
  offlineWidgetTest('position connue dans la zone : point bleu, carte centrée sur la zone', (tester) async {
    await _pump(tester, profile: _profile(located: true), livePosition: const ll.LatLng(45.41, -72.72));
    expect(find.byKey(const ValueKey('driver-home-live-dot')), findsOneWidget);
    expect(find.text(_t('driver_home_you_are_here')), findsOneWidget);
    expect(find.byKey(const ValueKey('driver-home-map')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  offlineWidgetTest('position hors zone (Terrebonne, base Granby) : la carte s’élargit pour montrer les deux', (tester) async {
    await _pump(tester, profile: _profile(located: true), livePosition: const ll.LatLng(45.6987, -73.6603));
    expect(find.byKey(const ValueKey('driver-home-live-dot')), findsOneWidget);
    expect(find.byKey(const ValueKey('driver-home-map-wide')), findsOneWidget);
    expect(find.byKey(const ValueKey('driver-home-map')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  offlineWidgetTest('position inconnue : pas de point, carte inchangée', (tester) async {
    await _pump(tester, profile: _profile(located: true));
    expect(find.byKey(const ValueKey('driver-home-live-dot')), findsNothing);
    expect(find.byKey(const ValueKey('driver-home-map')), findsOneWidget);
  });

  testWidgets('profil inconnu : GO désactivé sans erreur', (tester) async {
    final calls = await _pump(tester, profile: null);
    // 2026-11-28: while the profile loads, an approved driver on duty must
    // not read "off duty, your file must be approved".
    expect(find.text(_t('common_loading')), findsOneWidget);
    expect(find.text(_t('driver_home_offline_title')), findsNothing);
    expect(find.text(_t('driver_home_not_approved_subtitle')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('driver-home-go-button')));
    expect(calls, isEmpty);
    expect(tester.takeException(), isNull);
  });
}
