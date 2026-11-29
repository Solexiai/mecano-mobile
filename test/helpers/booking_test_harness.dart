import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:movik_connect/providers/firebase_auth_provider.dart';
import 'package:movik_connect/providers/locale_provider.dart';
import 'package:movik_connect/screens/delivery/delivery_request_flow_screen.dart';
import 'package:movik_connect/services/booking/booking_api.dart';
import 'package:movik_connect/services/booking/booking_draft.dart';
import 'package:movik_connect/services/booking/booking_photos.dart';
import 'package:movik_connect/widgets/booking_load_summary.dart';

class TestUser extends Fake implements fb.User {
  TestUser(this.verified);
  final bool verified;
  @override
  bool get emailVerified => verified;
  @override
  Future<void> reload() async {}
  @override
  Future<String?> getIdToken([bool forceRefresh = false]) async => 'test';
  @override
  Future<void> sendEmailVerification([
    fb.ActionCodeSettings? actionCodeSettings,
  ]) async {}
}

class BookingTestAuth extends FirebaseAuthProvider {
  /// [guest]: a guest session is already open (price with the email only,
  /// 2026-11-26). [guestSessionOpens]: a signed-out visitor is given one
  /// when the booking flow asks; false = the provider refuses, as when
  /// anonymous sign-in is not enabled.
  BookingTestAuth({
    bool signed = true,
    this.verified = true,
    bool guest = false,
    this.guestSessionOpens = false,
    this.upgradeFailure,
  }) : super(backendConfigured: false) {
    debugForceSignedIn = signed && !guest;
    debugForceGuest = guest;
    debugForceUid = guest
        ? 'booking_guest'
        : signed
        ? 'booking_test'
        : null;
    debugForceDisplayName = 'Test Client';
    debugForceEmail = 'test@example.invalid';
  }
  final bool verified;
  final bool guestSessionOpens;
  String? upgradeFailure;
  final List<Map<String, String>> upgrades = [];
  @override
  fb.User? get user => debugForceSignedIn ? TestUser(verified) : null;

  @override
  Future<bool> ensureGuestSession() async {
    // Asked during a build: never notify synchronously.
    await Future<void>.value();
    if (debugForceUid != null) return true;
    if (!guestSessionOpens) return false;
    debugForceGuest = true;
    debugForceUid = 'booking_guest';
    notifyListeners();
    return true;
  }

  @override
  Future<String?> upgradeGuestAccount({
    required String email,
    required String password,
    required String fullName,
    String locale = 'fr',
  }) async {
    upgrades.add({
      'email': email,
      'password': password,
      'fullName': fullName,
      'locale': locale,
    });
    if (upgradeFailure != null) return upgradeFailure;
    // Same identifier, now an account whose email is still to be verified.
    debugForceGuest = false;
    debugForceSignedIn = true;
    debugForceEmail = email;
    notifyListeners();
    return null;
  }
}

class MemoryBookingStorage extends BookingDraftStorage {
  MemoryBookingStorage(this.saved);
  BookingDraft? saved;
  int handoffs = 0;
  @override
  Future<BookingDraft?> load(String? uid) async =>
      saved == null ? null : BookingDraft.fromJson(saved!.data);
  @override
  Future<void> save(BookingDraft draft, String? uid) async {
    saved = BookingDraft.fromJson(draft.data);
  }

  @override
  Future<void> handoff() async {
    handoffs++;
  }
}

Map<String, dynamic> testQuote() => {
  'quoteId': 'test_quote',
  'customerTotal': 123.45,
  'vehicleCategory': 'cargo_van',
  'distanceKm': 10.0,
  'estimatedDurationMinutes': 20.0,
  'expiresAtMillis': DateTime.now()
      .add(const Duration(minutes: 15))
      .millisecondsSinceEpoch,
  'breakdown': {
    'missionBaseValue': 100.0,
    'customerServiceFee': 5.0,
    'taxAmount': 18.45,
  },
  'booking': {
    'load': {
      'items': [],
      'pickup': {},
      'dropoff': {},
      'handlers': 1,
      'equipment': [],
    },
  },
};
BookingDraft testDraft({int step = 0, int part = 0, bool quote = false}) {
  final d = BookingDraft(category: 'cat_furniture');
  d.step = step;
  d.part = part;
  d.items.add({
    'id': 'test-item',
    'category': 'sofa',
    'label': 'Canapé de test',
    'quantity': 1,
    'length': 25.4,
    'width': 50,
    'height': 60,
    'weight': 20,
    'dimension_unit': 'cm',
    'weight_unit': 'kg',
    'approximate': false,
    'upright': true,
    'photos': <String>[],
  });
  for (final key in ['pickup_access', 'dropoff_access']) {
    d.data[key] = <String, dynamic>{
      'floor': 0,
      'stairs': false,
      'elevator': false,
      'help': true,
      'details_version': 1,
      'confirmed_fields': ['floor', 'stairs', 'elevator'],
      'inside': false,
      'onsite_help': 'unknown',
    };
  }
  d.data['requested_at'] = '2099-01-01T12:00:00Z';
  d.data['pickup'] = {
    'line1': 'Test pickup',
    'city': 'Granby',
    'postal_code': 'J2G1A1',
    'formatted_address': 'Test pickup, Granby, J2G1A1',
    'place_id': 'test-pickup',
    'lat': 45.4,
    'lng': -72.7,
  };
  d.data['dropoff'] = {
    'line1': 'Test dropoff',
    'city': 'Granby',
    'postal_code': 'J2G1A2',
    'formatted_address': 'Test dropoff, Granby, J2G1A2',
    'place_id': 'test-dropoff',
    'lat': 45.41,
    'lng': -72.71,
  };
  d.data['contacts'] = {
    'pickup_name': 'Test Client',
    'pickup_phone': '+15145550100',
    'dropoff_name': 'Test Recipient',
    'dropoff_phone': '+15145550101',
    'instructions': '',
  };
  if (quote) {
    d.data['quote'] = testQuote();
    d.data['accepted'] = true;
    d.data['accepted_contract_hash'] = 'TEST-HASH-TEST';
    d.data['accepted_quote_id'] = 'test_quote';
    d.data['accepted_locale'] = 'fr';
  }
  return d;
}

Map<String, dynamic> testBookingPolicy({String version = 'TEST'}) => {
  'approved': true,
  'schema_version': 2,
  'version': version,
  'contract_hash': 'TEST-HASH-$version',
  'approval_reference': 'SIMULATION ONLY',
  'terms_url': 'https://example.invalid/terms',
  'privacy_url': 'https://example.invalid/privacy',
  'booking_terms_url': 'https://example.invalid/booking',
  'payment_text': {
    'fr': 'TEST: paiement',
    'en': 'TEST: payment',
    'es': 'TEST: pago',
  },
  'cancellation_text': {
    'fr': 'TEST: politique',
    'en': 'TEST: cancellation',
    'es': 'TEST: cancelación',
  },
  'setup_enabled': true,
  'documents': {
    for (final key in ['booking', 'terms', 'privacy'])
      key: {
        'version': '$version-$key',
        'url': 'https://example.invalid/$key',
        'content': {
          'fr': 'SIMULATION $key $version — texte intégral fictif.',
          'en': 'SIMULATION $key $version — fictional full text.',
          'es': 'SIMULACIÓN $key $version — texto completo ficticio.',
        },
      },
  },
};

class TestBookingApi implements BookingApi {
  final List<String> calls = [];
  final List<Map<String, dynamic>> payloads = [];
  Object? quoteError, createError;
  Duration delay = Duration.zero;
  bool cardReady = true;
  bool configurationAvailable = true;
  Map<String, dynamic> policy = testBookingPolicy();
  List<String> reasons = [];
  Map<String, dynamic> quote = testQuote();
  Map<String, dynamic>? profileData;
  @override
  Future<Map<String, dynamic>?> profile() async => profileData;
  @override
  Future<Map<String, dynamic>> call(
    String name, [
    Map<String, dynamic> data = const {},
  ]) async {
    calls.add(name);
    payloads.add(data);
    switch (name) {
      case 'getBookingConfiguration':
        if (!configurationAvailable) return {'policy': null};
        return {
          'availability': {
            'booking_enabled': true,
            'payment_enabled': true,
            'technical_error': false,
          },
          'policy': policy,
        };
      case 'getBookingDraft':
        return {'draft': null};
      case 'getBookingQuote':
        return quote;
      case 'getBookingCardStatus':
        return {'ready': cardReady};
      case 'reviewDeliveryLoad':
        return {
          'status': reasons.isEmpty ? 'ready' : 'review_required',
          'reasons': reasons,
        };
      case 'calculateDeliveryQuote':
        if (quoteError != null) throw quoteError!;
        return quote;
      case 'createDeliveryRequest':
        await Future<void>.delayed(delay);
        if (createError != null) throw createError!;
        return {'missionId': 'test_mission'};
      default:
        return {'saved': true};
    }
  }
}

Future<void> pumpBooking(
  WidgetTester tester, {
  required MemoryBookingStorage storage,
  required TestBookingApi api,
  BookingTestAuth? auth,
  String locale = 'fr',
  ThemeData? theme,
  bool photoIntakeEnabled = false,
  BookingPhotoUploader? photoUploader,
  Future<BookingPhotoSource?> Function()? photoPicker,
  BookingPhotoLoader? photoLoader,
}) async {
  SharedPreferences.setMockInitialValues({});
  final provider = auth ?? BookingTestAuth();
  final router = GoRouter(
    initialLocation: '/$locale/livraison/demande',
    routes: [
      GoRoute(
        path: '/$locale/livraison/demande',
        builder: (_, __) => DeliveryRequestFlowScreen(
          locale: locale,
          api: api,
          storage: storage,
          photoIntakeEnabled: photoIntakeEnabled,
          photoUploader: photoUploader,
          photoPicker: photoPicker,
          photoLoader: photoLoader,
        ),
      ),
      GoRoute(
        path: '/$locale/connexion',
        builder: (_, __) => const Scaffold(body: Text('AUTH_SCREEN')),
      ),
    ],
  );
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<LocaleProvider>(create: (_) => LocaleProvider()),
        ChangeNotifierProvider<FirebaseAuthProvider>.value(value: provider),
      ],
      child: MaterialApp.router(routerConfig: router, theme: theme),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> tapBooking(WidgetTester t, String label) async {
  final f = find.text(label).last;
  await t.ensureVisible(f);
  await t.pumpAndSettle();
  await t.tap(f);
  await t.pumpAndSettle();
}

/// Taps the widget with [key] when it is on screen; returns whether it was.
Future<bool> tapBookingKeyIfShown(WidgetTester t, String key) async {
  final f = find.byKey(ValueKey(key));
  if (f.evaluate().isEmpty) return false;
  await t.ensureVisible(f.first);
  await t.pumpAndSettle();
  await t.tap(f.first);
  await t.pumpAndSettle();
  return true;
}

/// The delivery details are one question per screen since 2026-10-23
/// (items, addresses + stairs, help, time). From any of these screens, walk
/// to the price with the draft's answers; unanswered stairs become "Non".
Future<void> goToBookingPrice(WidgetTester t) async {
  await tapBookingKeyIfShown(t, 'booking-next-items');
  for (final key in ['pickup', 'dropoff']) {
    // The selected answer is the filled button.
    bool selected(String a) => find
        .byWidgetPredicate(
          (w) => w is FilledButton && w.key == ValueKey('$key-stairs-$a'),
        )
        .evaluate()
        .isNotEmpty;
    if (!['no', 'yes', 'unknown'].any(selected)) {
      await tapBookingKeyIfShown(t, '$key-stairs-no');
    }
  }
  await tapBookingKeyIfShown(t, 'booking-next-where');
  await tapBookingKeyIfShown(t, 'booking-next-help');
  await tapBookingKeyIfShown(t, 'booking-see-price');
}

Future<void> disposeBooking(WidgetTester t) async {
  await t.pumpWidget(const SizedBox());
  await t.pumpAndSettle();
}
