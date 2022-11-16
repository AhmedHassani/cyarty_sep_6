import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/model/request/login_request.dart';
import 'package:cyarty/model/request/new_password_request.dart';
import 'package:cyarty/model/request/verify_request.dart';
import 'package:cyarty/model/response/user.dart';
import 'package:cyarty/repository/login_repository.dart';
import 'package:cyarty/repository/register_repository.dart';
import 'package:cyarty/views/login/login.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:cyarty/views/profile/profile.dart';
import 'package:cyarty/views/reset/reset.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class LoginController extends GetxController {
  Rx<TextEditingController> phoneController = TextEditingController().obs;
  Rx<TextEditingController> phoneResetController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;
  Rx<TextEditingController> otpResetController = TextEditingController().obs;
  Rx<TextEditingController> newPasswordController = TextEditingController().obs;

  Rx<User> user = User().obs;

  Box tokenBox = Get.find<Box>(tag: TOKEN);

  login() async {
    Get.defaultDialog(
      title: '',
      content: Center(child: const CircularProgressIndicator()),
    );
    final result = await loginRepository.login(
      LoginRequest(
        phone: phoneController.value.text,
        password: passwordController.value.text,
      ),
    );

    result.fold((l) {
      Get.back();
      l.errors.forEach((key, value) {
        print(value.first['error']);
        Get.snackbar(
          'خطآ',
          value.first['error'],
          snackPosition: SnackPosition.BOTTOM,
        );
      });
    }, (r) {
      Get.back();
      user.value = User.fromMap(r.data['data']);
      tokenBox.put(TOKEN, user.value.token);
      tokenBox.put(ID, user.value.id);
      tokenBox.put(TYPE, user.value.type);
      if (user.value.type == "customer") {
        Get.offAll(() => PostsPage());
      } else {
        // ProfilePage
        Get.offAll(
          () => ProfilePage(
            user: user.value,
          ),
        );
      }
    });
  }

  resetPassword() async {
    Get.defaultDialog(
      title: '',
      content: Center(child: const CircularProgressIndicator()),
    );
    final result =
        await loginRepository.forgetPassword(phoneResetController.value.text);

    result.fold((l) {
      Get.back();
      print(l);
    }, (r) {
      Get.back();
      print(r.data);
      if (r.data["success"]) {
        Get.to(
          () => ResetPasswordPage(
            phone: phoneResetController.value.text,
          ),
        );
      }
    });
  }

  forgetPassword(String phone) async {
    Get.defaultDialog(
      title: '',
      content: Center(child: const CircularProgressIndicator()),
    );
    final result = await loginRepository.resetPassword(NewPasswordRequest(
        newPassowrd: newPasswordController.value.text,
        phone: phone,
        otp: otpResetController.value.text));

    result.fold((l) {
      Get.back();

      showError(l.message);
    }, (r) {
      Get.back();

      if (r.data["success"]) {
        Get.offAll(() => LoginPage());
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    phoneController.value.dispose();
    phoneResetController.value.dispose();
    passwordController.value.dispose();
    otpResetController.value.dispose();
  }
}
