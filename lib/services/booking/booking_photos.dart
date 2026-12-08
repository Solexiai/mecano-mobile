import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'booking_photo_preparation.dart';
export 'booking_photo_preparation.dart'
    show BookingPhotoFormatException, BookingPhotoFailure;

typedef BookingPhotoUploader =
    Future<String?> Function({
      required String uid,
      required String draftId,
      required String itemId,
      required int slot,
    });

/// A photo chosen on the device, still to be checked and reduced. Calling it
/// may throw [BookingPhotoFormatException].
typedef BookingPhotoSource = Future<BookingPhotoUploader> Function();

/// Opens the phone's photo chooser. Call it straight from the tap, before any
/// network I/O: Safari on iPhone and Chrome on Android only open the chooser
/// from a user gesture. No capture attribute on web: the browser offers
/// camera and library as supported.
///
/// On an iPhone before iOS 16.4, and in Chrome before 113, closing the
/// chooser without choosing fires no event at all, so the returned future may
/// NEVER complete. Callers must not hold a busy state or a placeholder on it.
Future<BookingPhotoSource?> pickBookingPhoto() async {
  final file = await ImagePicker().pickImage(
    source: ImageSource.gallery,
    maxWidth: kIsWeb ? null : 1600,
    // Leave web input untouched until its original size and signature are checked.
    // Quality 100 re-encodes at full resolution and can inflate a valid photo
    // beyond the input limit before our bounded JPEG preparation runs.
    imageQuality: kIsWeb ? null : 82,
  );
  if (file == null) return null;
  return () => prepareBookingPhotoUpload(file);
}

/// Checks and reduces a chosen photo; the returned upload action must only
/// run after draft ownership is saved.
Future<BookingPhotoUploader> prepareBookingPhotoUpload(XFile file) async {
  if (await file.length() > maxBookingPhotoInputBytes) {
    throw const BookingPhotoFormatException(BookingPhotoFailure.inputTooLarge);
  }
  final bytes = await prepareBookingPhotoBytes(await file.readAsBytes());
  return ({
    required String uid,
    required String draftId,
    required String itemId,
    required int slot,
  }) async {
    final path = 'booking_photos/$uid/$draftId/$itemId/$slot.jpg';
    await FirebaseStorage.instance
        .ref(path)
        .putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    return path;
  };
}

/// Chooser, check and reduction in one step (driver app, proofs).
Future<BookingPhotoUploader?> selectBookingPhotoUpload() async {
  final source = await pickBookingPhoto();
  return source == null ? null : source();
}

Future<String?> uploadBookingPhoto({
  required String uid,
  required String draftId,
  required String itemId,
  required int slot,
}) async {
  final upload = await selectBookingPhotoUpload();
  return upload == null
      ? null
      : upload(uid: uid, draftId: draftId, itemId: itemId, slot: slot);
}
