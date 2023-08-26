import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/model/response/logged_user.dart';
import 'package:cyarty/views/home/home.dart';
import 'package:cyarty/views/login/login.dart';
import 'package:cyarty/views/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AuthController extends GetxController {
  Box tokenBox = Get.find<Box>(tag: TOKEN);

  InitializeController initializeController = Get.find<InitializeController>();

  Widget getFirst() {
    String type = tokenBox.get(TYPE, defaultValue: '') ?? '';
    return tokenBox.get(TOKEN, defaultValue: null) == null
        ? const HomePage()
        : const SplashScreen();
  }

  logout() {
    tokenBox.put(TYPE, null);
    tokenBox.put(ID, null);
    tokenBox.put(TOKEN, null);
    tokenBox.delete(TYPE);
    tokenBox.delete(ID);
    tokenBox.delete(TOKEN);
    initializeController.user.value = LoggedUser();
    Get.offAll(() => LoginPage());
  }
}
