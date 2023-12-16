import "dart:io";

import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:unique_identifier/unique_identifier.dart";

void showError({
  required BuildContext context,
  required String message,
}) {
  Get.snackbar(
    context.l10n.error,
    message,
    snackPosition: SnackPosition.BOTTOM,
  );
}

String? deviceIdentifier;
Future<void> initUniqueIdentifierState() async {
  try {
    deviceIdentifier = await UniqueIdentifier.serial;
    print("=========id ===$deviceIdentifier");
  } on PlatformException {
    deviceIdentifier = "Failed to get Unique Identifier";
  }
}

void showSuccess({
  required BuildContext context,
  required String message,
}) {
  Get.snackbar(
    context.l10n.info,
    message,
    backgroundColor: Colors.green,
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
  );
}

bool validateImage(File image) {
  final bytes = image.readAsBytesSync().lengthInBytes;
  final kb = bytes / 1024;
  final mb = kb / 1024;
  return mb > 2;
}
