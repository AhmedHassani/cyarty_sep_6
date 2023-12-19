import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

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
