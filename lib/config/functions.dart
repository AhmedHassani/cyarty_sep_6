import 'package:cyarty/config/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/home/home.dart';

showError(String message) {
  Get.snackbar(
    'error',
    message,
    snackPosition: SnackPosition.BOTTOM,
  );
}

showSuccess(String message) {
  Get.snackbar(
    'info',
    message,
    backgroundColor: Colors.green,
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
  );
}

showDialogUser() {
  Get.defaultDialog(
    content: SizedBox(
      width: 360,
      height: 40,
      child: Center(
        child: Text(
          'You must be logged in to continue'.tr,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    ),
    title: 'Alert'.tr,
    titleStyle: const TextStyle(color: secondaryColor, fontSize: 19),
    confirm: InkWell(
      child: Text(
        'Confirm'.tr,
        style: const TextStyle(
          fontSize: 18,
        ),
      ),
      onTap: () {
        Get.to(HomePage());
      },
    ),
    cancel: InkWell(
      child: Text(
        'Cancel'.tr,
        style: const TextStyle(fontSize: 18),
      ),
      onTap: () {
        Get.back();
      },
    ),
  );
}
