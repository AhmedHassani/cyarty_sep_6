import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/model/response/logged_user.dart';
import 'package:cyarty/views/home/home.dart';
import 'package:cyarty/views/login/login.dart';
import 'package:cyarty/views/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AuthController extends GetxController {
  Box tokenBox = Get.find<Box>(tag: tokenTag);

  InitializeController initializeController = Get.find<InitializeController>();

  Widget getFirst() {
    return tokenBox.get(tokenTag, defaultValue: null) == null
        ? const HomePage()
        : const SplashScreen();
  }

  logout() {
    tokenBox.put(typeTag, null);
    tokenBox.put(idTag, null);
    tokenBox.put(tokenTag, null);
    tokenBox.delete(typeTag);
    tokenBox.delete(idTag);
    tokenBox.delete(tokenTag);
    initializeController.user.value = LoggedUser();
    Get.offAll(() => const LoginPage());
  }
}
