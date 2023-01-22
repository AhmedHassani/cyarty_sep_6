import 'package:alice/alice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:intl/intl.dart';

const primaryColor = Color(0xff252B32);
const secondaryColor = Color(0xff004ABC);
const scaffoldBackgroundColor = Color(0xffE8ECF0);
    var outputFormat = DateFormat(DateFormat.YEAR_MONTH_DAY);
final oCcy = new NumberFormat("#,##0.00", "en_US");

const image_url = 'https://cyarty.com/storage/';
var outline = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(10)),
  borderSide: const BorderSide(
    width: 1,
    color: Colors.white,
  ), //<-- SEE HERE
);

final btnStyle = ElevatedButton.styleFrom(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  backgroundColor: Colors.white,
);

const TOKEN = 'token';
const USER = 'user';
const ID = 'id';
const TYPE = 'type';
const SETTINGS = 'settings';

String getImage(String path) {
  return image_url + path;
}

callNumber(String number) async{
  await FlutterPhoneDirectCaller.callNumber(number);
}

final alice = Alice(
      showNotification: true,
      showInspectorOnShake: true,
      darkTheme: false,
      maxCallsCount: 1000,
    );
  final border = OutlineInputBorder(
      borderSide: const BorderSide(width: 0, color: Colors.transparent),
      borderRadius: BorderRadius.circular(
        15,
      ),
    );