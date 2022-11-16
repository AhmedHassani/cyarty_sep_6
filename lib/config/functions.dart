import 'package:get/get.dart';

showError(String message) {
  Get.snackbar(
    'error',
    message,
    snackPosition: SnackPosition.BOTTOM,
  );
}
