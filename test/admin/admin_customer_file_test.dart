// Fiche client du service client (Daniel, 2026-11-10, phase 1).
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movik_connect/screens/dashboard/admin/users/admin_customer_file.dart';
import 'package:movik_connect/widgets/booking_load_summary.dart';

/// Livraison encore sans chauffeur, avec tout le détail (Daniel, 2026-12-09).
Map<String, dynamic> _detailedMission() => {
  'id': 'm_2',
  'status': 'offered',
  'pickup': '165 Rue des Pins Ouest, Québec',
  'dropoff': '420 Rue Dollard, Québec',
  'items': '1 × Base de lit, 1 × Grand miroir',
  'totalMinor': 9658,
  'createdAt': '2026-12-09T19:43:00.000Z',
  'pickupAt': '2026-12-12T17:00:00.000Z',
  'driverName': null,
  'depositStatus': 'captured',
  'tipMinor': 0,
  'distanceKm': 12.4,
  'durationMinutes': 18,
  'vehicleCategory': 'pickup_truck',
  'offeredDrivers': 7,
  'price': {
    'baseMinor': 6000,
    'handlingMinor': 1500,
    'surchargesMinor': 500,
    'discountMinor': 0,
    'subtotalMinor': 8000,
    'serviceFeeMinor': 400,
    'taxMinor': 1258,
  },
  'driverShare': {'minMinor': 6400, 'maxMinor': 6800, 'estimated': true},
  'commission': {'minMinor': 1200, 'maxMinor': 1600},
  'platformKeeps': {'minMinor': 1600, 'maxMinor': 2000},
  'bookingSnapshot': {
    'vehicle_assessment': 'driver_judgement',
    'load': {
      'timing_mode': 'scheduled',
      'requested_at': '2026-12-12T17:00:00.000Z',
      'items': [
        {
          'quantity': 1,
          'label': 'Grand miroir mural orné',
          'length_cm': null,
          'width_cm': null,
          'height_cm': null,
          'weight_kg': null,
          'photos': ['booking_photos/cust_1/draft_1/item_1/0.jpg'],
        },
      ],
      'pickup': {'help': true, 'onsite_help': 'yes'},
      'dropoff': {'help': false},
    },
  },
};

Map<String, dynamic> _file({bool canAct = true}) => {
  'canAct': canAct,
  'masked': !canAct,
  'account': {
    'userId': 'cust_1',
    'fullName': 'Marie Tremblay',
    'email': 'marie@example.test',
    'emailVerified': true,
    'createdAt': '2026-11-01T15:00:00.000Z',
    'lastSignInAt': '2026-11-10T14:00:00.000Z',
    'phone': canAct ? '450 555-1234' : '••• ••• 1234',
    'locale': 'fr',
    'cardOnFile': true,
  },
  'stats': {
    'deliveries': 2,
    'completed': 1,
    'cancelled': 1,
    'spentMinor': 10188,
    'tipsMinor': 945,
    'refundedMinor': 1000,
    'averageRatingGiven': 4.5,
    'quotesNotBooked': 1,
  },
  'badges': ['new', 'watch'],
  'missions': [
    {
      'id': 'm_1',
      'status': 'completed',
      'pickup': '12 rue Principale, Granby',
      'dropoff': '45 boul. Leclerc, Granby',
      'items': '1 × Divan',
      'totalMinor': 7243,
      'createdAt': '2026-11-08T15:00:00.000Z',
      'pickupAt': '2026-11-09T19:00:00.000Z',
      'driverName': 'Marc Caron',
      'depositStatus': 'captured',
      'tipMinor': 945,
    },
  ],
  'quotes': [
    {
      'id': 'q_1',
      'pickup': 'Bromont',
      'dropoff': 'Granby',
      'totalMinor': 9900,
      'createdAt': '2026-11-09T15:00:00.000Z',
    },
  ],
  'payments': [
    {
      'id': 'p_1',
      'kind': 'deposit',
      'status': 'captured',
      'capturedMinor': 2500,
      'refundedMinor': 0,
      'hasReceipt': true,
      'createdAt': '2026-11-08T15:00:00.000Z',
      'stripeUrl': 'https://dashboard.stripe.com/payments/pi_1',
    },
    {
      'id': 'p_2',
      'kind': 'delivery',
      'status': 'capture_failed',
      'authorizedMinor': 4743,
      'capturedMinor': 0,
      'hasReceipt': false,
      'createdAt': '2026-11-09T20:00:00.000Z',
    },
  ],
  'emails': [
    {
      'kind': 'booking_confirmed',
      'status': 'not_configured',
      'createdAt': '2026-11-08T15:00:00.000Z',
    },
  ],
  'notifications': [
    {
      'type': 'pickup_reminder_customer',
      'titleKey': 'notif_pickup_reminder_customer_title',
      'createdAt': '2026-11-09T15:00:00.000Z',
      'read': false,
    },
  ],
  'consents': [
    {
      'missionId': 'm_1',
      'termsVersion': 'V-2026-10',
      'acceptedAt': '2026-11-08T15:00:00.000Z',
      'marketing': true,
    },
  ],
  'notes': [
    {
      'id': 'n_1',
      'text': 'Préfère être appelé',
      'pinned': true,
      'authorName': 'Daniel',
      'createdAt': '2026-11-09T15:00:00.000Z',
    },
  ],
  'staffActions': [
    {
      'action': 'customer_note_added',
      'actorUserId': 'admin_1',
      'createdAt': '2026-11-09T15:00:00.000Z',
    },
  ],
};

class _Calls {
  _Calls(this.file);
  Map<String, dynamic> file;
  final calls = <(String, Map<String, dynamic>)>[];
  Future<Map<String, dynamic>> call(
    String name,
    Map<String, dynamic> data,
  ) async {
    calls.add((name, data));
    if (name == 'getAdminCustomerFile') return file;
    return {'outcome': 'sent'};
  }
}

Future<void> _pump(
  WidgetTester t,
  _Calls calls, {
  Size size = const Size(430, 932),
  double scale = 1,
  BookingPhotoLoader? photoLoader,
}) async {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = size;
  t.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(() {
    t.view.resetPhysicalSize();
    t.view.resetDevicePixelRatio();
    t.platformDispatcher.clearTextScaleFactorTestValue();
  });
  await t.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AdminCustomerFile(
              userId: 'cust_1',
              locale: 'fr',
              call: calls.call,
              photoLoader: photoLoader,
            ),
          ],
        ),
      ),
    ),
  );
  await t.pumpAndSettle();
}

Future<void> _tap(WidgetTester t, Finder f) async {
  await t.ensureVisible(f);
  await t.pumpAndSettle();
  await t.tap(f);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('en-tête, pastilles et chiffres clés', (t) async {
    final calls = _Calls(_file());
    await _pump(t, calls);
    expect(calls.calls.first.$1, 'getAdminCustomerFile');
    expect(calls.calls.first.$2, {'userId': 'cust_1'});
    expect(find.byKey(const ValueKey('badge-new')), findsOneWidget);
    expect(find.byKey(const ValueKey('badge-watch')), findsOneWidget);
    expect(find.textContaining('450 555-1234'), findsOneWidget);
    expect(find.textContaining('vérifié ✓'), findsOneWidget);
    expect(
      find.descendant(of: find.byKey(const ValueKey('stat-spent')), matching: find.textContaining('101,88')),
      findsOneWidget,
    );
    expect(find.textContaining('4,5 ★'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('livraisons : détail et renvoi de la confirmation', (t) async {
    final calls = _Calls(_file());
    await _pump(t, calls);
    expect(find.text('12 rue Principale, Granby → 45 boul. Leclerc, Granby'), findsOneWidget);
    expect(find.byKey(const ValueKey('customer-quote-q_1')), findsOneWidget);
    await _tap(t, find.text('12 rue Principale, Granby → 45 boul. Leclerc, Granby'));
    expect(find.textContaining('Marc Caron'), findsOneWidget);
    await _tap(t, find.byKey(const ValueKey('resend-confirmation-m_1')));
    expect(
      calls.calls.where((c) => c.$1 == 'resendCustomerEmail').single.$2,
      {'userId': 'cust_1', 'kind': 'booking_confirmed', 'missionId': 'm_1'},
    );
    expect(find.text('Confirmation renvoyée.'), findsOneWidget);
  });

  // Daniel, 2026-12-09 : « voir tous les détails, le km, le temps, combien ça
  // donne de commission, même les photos ».
  testWidgets('livraison : trajet, prix, part du chauffeur, commission et photos', (t) async {
    final bytes = File('assets/home/brand_logo.png').readAsBytesSync();
    final requested = <String>[];
    Future<Uint8List?> loader(String path) async {
      requested.add(path);
      return bytes;
    }

    final file = _file()..['missions'] = [_detailedMission()];
    for (final size in [const Size(375, 812), const Size(1440, 900)]) {
      // Un nouvel écran à chaque taille (sinon la fiche garde son état).
      await t.pumpWidget(const SizedBox());
      requested.clear();
      await _pump(t, _Calls(file), size: size, photoLoader: loader);
      await _tap(t, find.text('165 Rue des Pins Ouest, Québec → 420 Rue Dollard, Québec'));
      expect(find.textContaining('12,4 km · environ 18 min de route'), findsOneWidget);
      expect(find.textContaining('Camionnette'), findsOneWidget);
      expect(find.textContaining('7 chauffeur(s)'), findsOneWidget);

      final money = find.byKey(const ValueKey('customer-mission-money-m_2'));
      Finder inMoney(String text) => find.descendant(of: money, matching: find.textContaining(text));
      // Les trois montants d'abord.
      Finder figure(String name, String text) => find.descendant(
        of: find.byKey(ValueKey('customer-mission-$name-m_2')),
        matching: find.textContaining(text),
      );
      expect(figure('pays', 'Le client paie'), findsOneWidget);
      expect(figure('pays', '96,58'), findsOneWidget);
      expect(figure('driver', 'Le livreur reçoit (estimé)'), findsOneWidget);
      expect(figure('driver', '64,00'), findsOneWidget);
      expect(figure('platform', 'Movi-K reçoit (estimé)'), findsOneWidget);
      expect(figure('platform', '16,00'), findsOneWidget);
      expect(inMoney('60,00'), findsOneWidget); // trajet
      expect(inMoney('15,00'), findsOneWidget); // manutention et options
      expect(inMoney('80,00'), findsOneWidget); // sous-total
      expect(inMoney('12,58'), findsOneWidget); // taxes
      expect(inMoney('96,58'), findsNWidgets(2)); // total : en haut et dans le détail
      expect(inMoney('Part du chauffeur (estimée)'), findsOneWidget);
      expect(inMoney('64,00'), findsNWidgets(2)); // part du chauffeur : en haut et dans le détail
      expect(inMoney('12,00'), findsOneWidget); // commission, bas de la fourchette
      expect(inMoney('Movi-K garde'), findsOneWidget);
      expect(inMoney('d’après les offres envoyées'), findsOneWidget);
      expect(inMoney('Avant les frais Stripe'), findsOneWidget);

      // Ce que voient les chauffeurs : objets, aide demandée et photos.
      final load = find.byKey(const ValueKey('customer-mission-load-m_2'));
      expect(load, findsOneWidget);
      expect(find.descendant(of: load, matching: find.textContaining('Grand miroir mural orné')), findsOneWidget);
      expect(find.descendant(of: load, matching: find.text('Le chauffeur aide à charger')), findsOneWidget);
      expect(requested.toSet(), {'booking_photos/cust_1/draft_1/item_1/0.jpg'});
      expect(find.descendant(of: load, matching: find.byType(Image)), findsOneWidget);
      expect(t.takeException(), isNull, reason: '$size');
    }
  });

  testWidgets('livraison acceptée : part exacte ; sans offre : rien d’inventé', (t) async {
    final accepted = _detailedMission()
      ..['driverName'] = 'Marc Caron'
      ..['status'] = 'assigned'
      ..['driverShare'] = {'minMinor': 6400, 'maxMinor': 6400, 'estimated': false}
      ..['commission'] = {'minMinor': 1600, 'maxMinor': 1600}
      ..['platformKeeps'] = {'minMinor': 2000, 'maxMinor': 2000}
      ..['bookingSnapshot'] = null;
    await _pump(t, _Calls(_file()..['missions'] = [accepted]));
    await _tap(t, find.text('165 Rue des Pins Ouest, Québec → 420 Rue Dollard, Québec'));
    final money = find.byKey(const ValueKey('customer-mission-money-m_2'));
    expect(find.descendant(of: money, matching: find.text('Part du chauffeur')), findsOneWidget);
    expect(find.descendant(of: money, matching: find.textContaining('estimée')), findsNothing);
    expect(find.descendant(of: money, matching: find.text('Le livreur reçoit')), findsOneWidget);
    expect(find.descendant(of: money, matching: find.text('Movi-K reçoit')), findsOneWidget);
    expect(find.descendant(of: money, matching: find.textContaining('20,00')), findsNWidgets(2));
    expect(find.textContaining('chauffeur(s)'), findsNothing);
    expect(find.byKey(const ValueKey('customer-mission-load-m_2')), findsNothing);

    await t.pumpWidget(const SizedBox());
    final waiting = _detailedMission()
      ..['offeredDrivers'] = 0
      ..['driverShare'] = null
      ..['commission'] = null
      ..['platformKeeps'] = null
      ..['bookingSnapshot'] = null;
    await _pump(t, _Calls(_file()..['missions'] = [waiting]));
    await _tap(t, find.text('165 Rue des Pins Ouest, Québec → 420 Rue Dollard, Québec'));
    expect(find.textContaining('dès qu’une offre part à un chauffeur'), findsOneWidget);
    expect(find.textContaining('Movi-K garde'), findsNothing);
    expect(find.byKey(const ValueKey('customer-mission-pays-m_2')), findsOneWidget);
    expect(find.byKey(const ValueKey('customer-mission-driver-m_2')), findsNothing);

    // Aucune offre encore partie : estimation au taux de commission standard.
    await t.pumpWidget(const SizedBox());
    final standard = _detailedMission()
      ..['offeredDrivers'] = 0
      ..['driverShare'] = {'minMinor': 6400, 'maxMinor': 6400, 'estimated': true, 'basis': 'standard'}
      ..['commission'] = {'minMinor': 1600, 'maxMinor': 1600}
      ..['platformKeeps'] = {'minMinor': 2000, 'maxMinor': 2000}
      ..['bookingSnapshot'] = null;
    await _pump(t, _Calls(_file()..['missions'] = [standard]));
    await _tap(t, find.text('165 Rue des Pins Ouest, Québec → 420 Rue Dollard, Québec'));
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('customer-mission-driver-m_2')),
        matching: find.textContaining('64,00'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('customer-mission-platform-m_2')),
        matching: find.textContaining('20,00'),
      ),
      findsOneWidget,
    );
    expect(find.textContaining('taux de commission standard'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('paiements : statut, reçu renvoyé seulement si encaissé', (t) async {
    final calls = _Calls(_file());
    await _pump(t, calls);
    await _tap(t, find.byKey(const ValueKey('customer-file-tab-payments')));
    expect(find.text('Dépôt'), findsOneWidget);
    expect(find.text('Refusé'), findsOneWidget);
    expect(find.byKey(const ValueKey('resend-receipt-p_1')), findsOneWidget);
    expect(find.byKey(const ValueKey('resend-receipt-p_2')), findsNothing);
    await _tap(t, find.byKey(const ValueKey('resend-receipt-p_1')));
    expect(
      calls.calls.where((c) => c.$1 == 'resendCustomerEmail').single.$2,
      {'userId': 'cust_1', 'kind': 'payment_receipt', 'paymentId': 'p_1'},
    );
  });

  testWidgets('communications : courriels, notifications, conditions acceptées', (t) async {
    await _pump(t, _Calls(_file()));
    await _tap(t, find.byKey(const ValueKey('customer-file-tab-messages')));
    expect(find.text('Réservation confirmée'), findsOneWidget);
    expect(find.textContaining('service de courriel pas configuré'), findsOneWidget);
    expect(find.text('Rappel : votre livraison dans 4 h'), findsOneWidget);
    expect(find.textContaining('V-2026-10'), findsOneWidget);
    expect(find.textContaining('Offres promotionnelles : oui'), findsOneWidget);
  });

  testWidgets('notes internes : ajouter et épingler', (t) async {
    final calls = _Calls(_file());
    await _pump(t, calls);
    await _tap(t, find.byKey(const ValueKey('customer-file-tab-notes')));
    expect(find.text('Préfère être appelé'), findsOneWidget);
    await t.enterText(find.byKey(const ValueKey('customer-note-input')), 'Client très gentil');
    await _tap(t, find.byKey(const ValueKey('customer-note-add')));
    expect(
      calls.calls.where((c) => c.$1 == 'addCustomerNote').single.$2,
      {'userId': 'cust_1', 'text': 'Client très gentil'},
    );
    await _tap(t, find.byKey(const ValueKey('customer-note-pin-n_1')));
    expect(
      calls.calls.where((c) => c.$1 == 'setCustomerNotePinned').single.$2,
      {'noteId': 'n_1', 'pinned': false},
    );
  });

  testWidgets('analyste : vue masquée, aucune action', (t) async {
    await _pump(t, _Calls(_file(canAct: false)));
    expect(find.textContaining('Vue analyste'), findsOneWidget);
    expect(find.textContaining('••• ••• 1234'), findsOneWidget);
    await _tap(t, find.text('12 rue Principale, Granby → 45 boul. Leclerc, Granby'));
    expect(find.byKey(const ValueKey('resend-confirmation-m_1')), findsNothing);
    await _tap(t, find.byKey(const ValueKey('customer-file-tab-notes')));
    expect(find.byKey(const ValueKey('customer-note-input')), findsNothing);
  });

  testWidgets('téléphone, texte 200 % : aucun débordement', (t) async {
    await _pump(t, _Calls(_file()), size: const Size(375, 812), scale: 2);
    for (final tab in ['payments', 'messages', 'notes']) {
      await _tap(t, find.byKey(ValueKey('customer-file-tab-$tab')));
    }
    expect(t.takeException(), isNull);
  });
}
