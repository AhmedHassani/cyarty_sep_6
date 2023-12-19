import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:unique_identifier/unique_identifier.dart";

part "device_id.g.dart";

@riverpod
String? getDeviceId(GetDeviceIdRef ref) {
  throw UnimplementedError();
}

Future<String?> initUniqueIdentifierState() async {
  try {
    return await UniqueIdentifier.serial;
  } catch (e) {
    return null;
  }
}
