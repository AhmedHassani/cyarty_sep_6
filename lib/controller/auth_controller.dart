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
  Box tokenBox = Get.find<Box>(tag: tokenPrefKey);

  InitializeController initializeController = Get.find<InitializeController>();

  Widget getFirst() {
    return tokenBox.get(tokenPrefKey, defaultValue: null) == null
        ? const HomePage()
        : const SplashScreen();
  }

  logout() {
    tokenBox.put(typePrefKey, null);
    tokenBox.put(idPrefKey, null);
    tokenBox.put(tokenPrefKey, null);
    tokenBox.delete(typePrefKey);
    tokenBox.delete(idPrefKey);
    tokenBox.delete(tokenPrefKey);
    initializeController.user.value = LoggedUser();
    Get.offAll(() => LoginPage());
  }
}
