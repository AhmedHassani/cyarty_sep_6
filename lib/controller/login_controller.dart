import 'package:cyarty/config/constant.dart';
import 'package:cyarty/model/request/login_request.dart';
import 'package:cyarty/model/response/user.dart';
import 'package:cyarty/repository/login_repository.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class LoginController extends GetxController {
  Rx<TextEditingController> phoneController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;

  Rx<User> user = User().obs;

  Box tokenBox = Get.find<Box>(tag: TOKEN);

  login() async {
    Get.defaultDialog(
      title: '',
      content: Center(child: const CircularProgressIndicator()),
    );
    final result = await loginRepository.login(LoginRequest(
        phone: phoneController.value.text,
        password: passwordController.value.text));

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
      tokenBox.put(TYPE, user.value.type);
      Get.offAll(() => PostsPage());
    });
  }
}
