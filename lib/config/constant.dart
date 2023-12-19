import "package:flutter/material.dart";

var outline = const OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(10)),
  borderSide: BorderSide(
    width: 1,
    color: Colors.grey,
  ),
);

final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
);

const String tokenTag = "token";
const String userTag = "user";
const String idTag = "id";
const String typeTag = "type";
const String settingsTag = "settings";

final OutlineInputBorder border = OutlineInputBorder(
  borderSide: const BorderSide(width: 0, color: Colors.transparent),
  borderRadius: BorderRadius.circular(
    15,
  ),
);
