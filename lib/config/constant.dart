import 'package:alice/alice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:intl/intl.dart';

const primaryColor = Color(0xff252B32);
const secondaryColor = Color(0xff004ABC);
const scaffoldBackgroundColor = Color(0xffE8ECF0);
var outputFormat = DateFormat(DateFormat.YEAR_MONTH_DAY);
final oCcy = NumberFormat("#,##0.00", "en_US");

const storageApiURL = 'https://cyarty.com/storage/';
var outline = const OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(10)),
  borderSide: BorderSide(
    width: 1,
    color: Colors.grey,
  ), //<-- SEE HERE
);
Alice alice = Alice();

final btnStyle = ElevatedButton.styleFrom(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  backgroundColor: Colors.black,
);

const tokenPrefKey = 'token';
const userPrefKey = 'user';
const idPrefKey = 'id';
const typePrefKey = 'type';
const settingsPrefKey = 'settings';

String getImage(String path) {
  return storageApiURL + path;
}

callNumber(String number) async {
  await FlutterPhoneDirectCaller.callNumber(number);
}

final border = OutlineInputBorder(
  borderSide: const BorderSide(width: 0, color: Colors.transparent),
  borderRadius: BorderRadius.circular(
    15,
  ),
);
