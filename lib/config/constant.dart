import "package:alice/alice.dart";
import "package:flutter/material.dart";
import "package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart";
import "package:intl/intl.dart";

const Color primaryColor = Color(0xff252B32);
const Color secondaryColor = Color(0xff004ABC);
const Color scaffoldBackgroundColor = Color(0xffE8ECF0);
final DateFormat outputFormat = DateFormat(DateFormat.YEAR_MONTH_DAY);
final NumberFormat oCcy = NumberFormat("#,##0.00", "en_US");

const storageApiURL = "https://cyarty.com/storage/";
var outline = const OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(10)),
  borderSide: BorderSide(
    width: 1,
    color: Colors.grey,
  ), //<-- SEE HERE
);
final Alice alice = Alice();

final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  backgroundColor: Colors.black,
);

const String tokenTag = "token";
const String userTag = "user";
const String idTag = "id";
const String typeTag = "type";
const String settingsTag = "settings";

String getImage(String path) {
  return storageApiURL + path;
}

Future<void> callNumber(String number) async {
  await FlutterPhoneDirectCaller.callNumber(number);
}

final OutlineInputBorder border = OutlineInputBorder(
  borderSide: const BorderSide(width: 0, color: Colors.transparent),
  borderRadius: BorderRadius.circular(
    15,
  ),
);
