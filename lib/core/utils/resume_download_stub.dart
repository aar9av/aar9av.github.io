import 'dart:typed_data';

/// Non-web stub for triggering browser PDF download.
Future<bool> triggerPdfDownload({
  required Uint8List bytes,
  required String fileName,
}) async {
  return false;
}
