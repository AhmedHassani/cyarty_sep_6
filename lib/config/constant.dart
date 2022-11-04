import 'package:flutter/material.dart';

const primaryColor = Color(0xff252B32);
const secondaryColor = Color(0xff004ABC);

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
const TYPE = 'type';
const SETTINGS = 'settings';
