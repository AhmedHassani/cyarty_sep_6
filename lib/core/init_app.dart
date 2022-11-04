import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class InitApp {
  static init_db() async {
    WidgetsFlutterBinding.ensureInitialized();

    await Hive.initFlutter();
    final Box settingsBox = await Hive.openBox(SETTINGS);
    final Box tokenBox = await Hive.openBox(TOKEN);
    Get.put<Box>(settingsBox, tag: SETTINGS);
    Get.put<Box>(tokenBox, tag: TOKEN);
    Network.initializeInterceptors();
    AuthController authController = AuthController();
    Get.put<AuthController>(authController);
  }
}
