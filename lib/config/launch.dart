import "package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart";

Future<void> launchPhoneCall(String number) async {
  await FlutterPhoneDirectCaller.callNumber(number);
}
