import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
