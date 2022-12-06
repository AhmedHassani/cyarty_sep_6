import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/database/user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class InitApp {
  static init_db() async {
    WidgetsFlutterBinding.ensureInitialized();
    final dir = await getApplicationSupportDirectory();

    await Hive.initFlutter();

    Hive.registerAdapter(UserResultAdapter());
    final Box settingsBox = await Hive.openBox(SETTINGS);
    final Box tokenBox = await Hive.openBox(TOKEN);
    final Box userBox = await Hive.openBox(USER);
    Get.put<Box>(settingsBox, tag: SETTINGS);
    Get.put<Box>(tokenBox, tag: TOKEN);
    Get.put<Box>(userBox, tag: USER);
    await Hive.openBox('persons');

    Network.initializeInterceptors();

    LoginController loginController = LoginController();

    InitializeController initializeController = InitializeController();
    Get.put<InitializeController>(initializeController);
    AuthController authController = AuthController();
    Get.put<AuthController>(authController);
    Get.put<LoginController>(loginController);
  }
}
