import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/model/response/logged_user.dart';
import 'package:cyarty/model/response/user.dart';
import 'package:cyarty/views/home/home.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:cyarty/views/profile/profile.dart';
import 'package:cyarty/views/splash/splash_screen.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AuthController extends GetxController {
  Box tokenBox = Get.find<Box>(tag: TOKEN);

  InitializeController initializeController = Get.find<InitializeController>();

  Widget getFirst() {
    String type = tokenBox.get(TYPE, defaultValue: '') ?? '';
    return tokenBox.get(TOKEN, defaultValue: null) == null
        ? HomePage()
        : SplashScreen();
  }

  logout() {
    tokenBox.put(TYPE, null);
    tokenBox.put(ID, null);
    tokenBox.put(TOKEN, null);
    initializeController.user.value = LoggedUser();
    Get.offAll(() => HomePage());
  }
}
