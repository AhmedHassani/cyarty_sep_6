import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/model/response/logged_user.dart";
import "package:cyarty/views/home/home_page.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:cyarty/views/splash/splash_screen.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";

class AuthController extends GetxController {
  Box tokenBox = Get.find<Box>(tag: tokenTag);

  InitializeController initializeController = Get.find<InitializeController>();

  Widget getFirst() {
    return tokenBox.get(tokenTag, defaultValue: null) == null
        ? const HomePage()
        : const SplashScreen();
  }

  Future<void> logout() async {
    await tokenBox.put(typeTag, null);
    await tokenBox.put(idTag, null);
    await tokenBox.put(tokenTag, null);
    await tokenBox.delete(typeTag);
    await tokenBox.delete(idTag);
    await tokenBox.delete(tokenTag);
    initializeController.user.value = LoggedUser();
    await Get.offAll(() => const LoginPage());
  }
}
