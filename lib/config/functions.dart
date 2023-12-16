import "dart:io";

import "package:cyarty/config/constant.dart";
import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:unique_identifier/unique_identifier.dart";

import "../views/login/login_page.dart";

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

Future<void> showDialogUser() {
  return Get.defaultDialog(
    radius: 10,
    content: SizedBox(
      width: 300,
      height: 98,
      child: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Please sign in to continue using this feature.".tr,
              style: TextStyle(fontSize: 17, color: Colors.grey[700]),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                InkWell(
                  child: Container(
                    width: 100,
                    height: 32,
                    decoration: BoxDecoration(
                      color: secondaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "LOGIN".tr,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    Get.to(() => const LoginPage());
                  },
                ),
                const SizedBox(width: 10),
                InkWell(
                  child: Container(
                    width: 100,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        "Cancel".tr,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    title: "Warning".tr,
    titleStyle: const TextStyle(color: Colors.black, fontSize: 17),
  );
}

bool validateImage(File image) {
  final bytes = image.readAsBytesSync().lengthInBytes;
  final kb = bytes / 1024;
  final mb = kb / 1024;
  return mb > 2;
}
