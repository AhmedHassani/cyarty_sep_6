import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/database/user.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class InitApp {
  static initDB() async {
    WidgetsFlutterBinding.ensureInitialized();

    await Firebase.initializeApp();
    initUniqueIdentifierState();
    await Hive.initFlutter();

    EasyLoading.instance
      ..displayDuration = const Duration(milliseconds: 2000)
      ..indicatorType = EasyLoadingIndicatorType.fadingCircle
      ..loadingStyle = EasyLoadingStyle.dark
      ..indicatorSize = 45.0
      ..radius = 10.0
      ..progressColor = Colors.yellow
      ..backgroundColor = Colors.green
      ..indicatorColor = Colors.yellow
      ..textColor = Colors.yellow
      ..maskColor = Colors.blue.withOpacity(0.5)
      ..userInteractions = true
      ..dismissOnTap = false;
    FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

    firebaseMessaging.subscribeToTopic('all');
    firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    firebaseMessaging.getToken().then((token) {
// Print the Token in Console
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null) {}
    });

    Hive.registerAdapter(UserResultAdapter());
    final Box settingsBox = await Hive.openBox(settingsPrefKey);
    final Box tokenBox = await Hive.openBox(tokenPrefKey);
    final Box userBox = await Hive.openBox(userPrefKey);
    Get.put<Box>(settingsBox, tag: settingsPrefKey);
    Get.put<Box>(tokenBox, tag: tokenPrefKey);
    Get.put<Box>(userBox, tag: userPrefKey);
    await Hive.openBox('persons');

    Network.initializeInterceptors();

    LoginController loginController = LoginController();

    InitializeController initializeController = InitializeController();
    Get.put<InitializeController>(initializeController);
    AuthController authController = AuthController();
    Get.put<AuthController>(authController);
    Get.put<LoginController>(loginController);
  }

  Future firebaseMessagingBackgroundHandler(RemoteMessage message) async {}
}
