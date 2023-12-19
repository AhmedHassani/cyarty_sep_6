import "dart:io";

bool validateImage(File image) {
  final bytes = image.readAsBytesSync().lengthInBytes;
  final kb = bytes / 1024;
  final mb = kb / 1024;
  return mb > 2;
}
