// Photo chooser on phones (2026-11-29). On an iPhone before iOS 16.4 and in
// Chrome before 113, closing the chooser without a photo fires no event: the
// page must never wait on it with greyed-out buttons or a placeholder item.
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movik_connect/services/booking/booking_photos.dart';
import 'package:movik_connect/widgets/photo_booking_item.dart';
import '../helpers/booking_test_harness.dart';

Future<String?> _upload({
  required String uid,
  required String draftId,
  required String itemId,
  required int slot,
}) async => 'booking_photos/$uid/$draftId/$itemId/$slot.jpg';

bool _enabled(WidgetTester t, String key) =>
    t.widget<ButtonStyleButton>(find.byKey(ValueKey(key))).onPressed != null;

void main() {
  final bytes = File('assets/home/brand_logo.png').readAsBytesSync();

  testWidgets('an old iPhone closing the chooser silently leaves the page usable', (
    t,
  ) async {
    final draft = testDraft()..items.clear();
    final storage = MemoryBookingStorage(draft);
    var chooserOpened = 0;
    var silent = true;
    await pumpBooking(
      t,
      storage: storage,
      api: TestBookingApi(),
      photoIntakeEnabled: true,
      photoLoader: (_) async => bytes,
      photoPicker: () {
        chooserOpened++;
        // No change event, no cancel event: the future never completes.
        if (silent) return Completer<BookingPhotoSource?>().future;
        return Future.value(() async => _upload);
      },
    );
    await tapBooking(t, 'Commencer par une photo');
    expect(chooserOpened, 1);
    // Nothing added, nothing busy, nothing saved.
    expect(find.byType(PhotoBookingItem), findsNothing);
    expect(storage.saved?.items ?? [], isEmpty);
    expect(_enabled(t, 'photo-new-object'), isTrue);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    // The next tap works as if nothing had happened.
    silent = false;
    await tapBooking(t, 'Commencer par une photo');
    expect(chooserOpened, 2);
    expect(storage.saved!.items, hasLength(1));
    expect(storage.saved!.items.single['photos'], hasLength(1));
    expect(find.byType(PhotoBookingItem), findsOneWidget);
    expect(t.takeException(), isNull);
    await disposeBooking(t);
  });

  testWidgets('closing the chooser without a photo changes nothing', (t) async {
    final draft = testDraft()..items.clear();
    final storage = MemoryBookingStorage(draft);
    await pumpBooking(
      t,
      storage: storage,
      api: TestBookingApi(),
      photoIntakeEnabled: true,
      photoPicker: () async => null,
    );
    for (var i = 0; i < 3; i++) {
      await tapBooking(t, 'Commencer par une photo');
      expect(find.byType(PhotoBookingItem), findsNothing);
      expect(storage.saved?.items ?? [], isEmpty);
      expect(_enabled(t, 'photo-new-object'), isTrue);
    }
    await disposeBooking(t);
  });

  testWidgets('a photo the browser cannot prepare says so and frees the page', (
    t,
  ) async {
    final draft = testDraft()..items.clear();
    final storage = MemoryBookingStorage(draft);
    await pumpBooking(
      t,
      storage: storage,
      api: TestBookingApi(),
      photoIntakeEnabled: true,
      photoPicker: () async => () async {
        throw const BookingPhotoFormatException(
          BookingPhotoFailure.processingFailed,
        );
      },
    );
    await tapBooking(t, 'Commencer par une photo');
    expect(
      find.textContaining('Le navigateur n’a pas pu préparer cette photo'),
      findsOneWidget,
    );
    expect(find.byType(PhotoBookingItem), findsNothing);
    expect(storage.saved?.items ?? [], isEmpty);
    expect(_enabled(t, 'photo-new-object'), isTrue);
    await disposeBooking(t);
  });

  testWidgets('photos access refused by the phone: a message, nothing stuck', (
    t,
  ) async {
    final draft = testDraft()..items.clear();
    final storage = MemoryBookingStorage(draft);
    await pumpBooking(
      t,
      storage: storage,
      api: TestBookingApi(),
      photoIntakeEnabled: true,
      photoPicker: () async => throw StateError('photo_access_denied'),
    );
    await tapBooking(t, 'Commencer par une photo');
    expect(find.textContaining('accès aux photos'), findsOneWidget);
    expect(find.byType(PhotoBookingItem), findsNothing);
    expect(_enabled(t, 'photo-new-object'), isTrue);
    expect(t.takeException(), isNull);
    await disposeBooking(t);
  });

  testWidgets('the plus button on an item follows the same rule', (t) async {
    final draft = testDraft()..items.clear();
    final storage = MemoryBookingStorage(draft);
    var silent = false;
    await pumpBooking(
      t,
      storage: storage,
      api: TestBookingApi(),
      photoIntakeEnabled: true,
      photoLoader: (_) async => bytes,
      photoPicker: () => silent
          ? Completer<BookingPhotoSource?>().future
          : Future.value(() async => _upload),
    );
    await tapBooking(t, 'Commencer par une photo');
    final id = storage.saved!.items.single['id'];
    silent = true;
    final plus = find.byKey(ValueKey('photo-add-$id'));
    await t.ensureVisible(plus);
    await t.tap(plus);
    await t.pumpAndSettle();
    expect(storage.saved!.items.single['photos'], hasLength(1));
    expect(_enabled(t, 'photo-new-object'), isTrue);
    silent = false;
    await t.tap(plus);
    await t.pumpAndSettle();
    expect(storage.saved!.items.single['photos'], hasLength(2));
    expect(t.takeException(), isNull);
    await disposeBooking(t);
  });
}
