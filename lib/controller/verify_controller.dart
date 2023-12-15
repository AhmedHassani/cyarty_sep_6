import "package:cyarty/config/functions.dart";

import "package:cyarty/model/request/verify_request.dart";
import "package:cyarty/repository/register_repository.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

class VerifyController extends GetxController {
  Rx<TextEditingController> otpController = TextEditingController().obs;

  Future<bool> resendOtp(
    BuildContext context,
    String phone,
  ) async {
    Get.defaultDialog(
      title: "",
      content: const Center(child: CircularProgressIndicator()),
    );
    var response = await registerRepository.resendOtp(phone);

    print(phone);
    response.fold((l) {
      Get.back();
      if (l.errors.isNotEmpty) {
        l.errors.forEach((key, value) {
          Get.snackbar(
            "خطآ",
            value.first,
            snackPosition: SnackPosition.BOTTOM,
          );
        });
      }
      print(l.message);
    }, (r) {
      Get.back();
      showSuccess(context: context, message: "تم اعادة ارسال الرمز");
    });
    return response.isRight();
  }

  Future<bool> verify(
    BuildContext context,
    String phone,
  ) async {
    if (otpController.value.text.length < 6) {
      showError(
        context: context,
        message: "يجب ان يتكون رمز التفعيل من ٦ احرف او ارقام",
      );
      return false;
    } else {
      Get.defaultDialog(
        title: "",
        content: const Center(child: CircularProgressIndicator()),
      );
      var response = await registerRepository.verify(
        VerifyRequest(otp: otpController.value.text, phone: phone),
      );
      response.fold((l) {
        Get.back();
        if (l.errors.isNotEmpty) {
          l.errors.forEach((key, value) {
            Get.snackbar(
              "خطآ",
              value.first,
              snackPosition: SnackPosition.BOTTOM,
            );
          });
        }
        print(l.message);
      }, (r) {
        //Here =========

        Get.back();
      });
      return response.isRight();
    }
  }
}
