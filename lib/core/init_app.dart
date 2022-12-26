import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/database/user.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class InitApp {
  static init_db() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    final dir = await getApplicationSupportDirectory();

    await Hive.initFlutter();
    FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      provisional: false,
      sound: true,
    );

    _firebaseMessaging.subscribeToTopic('all');
    _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    _firebaseMessaging.getToken().then((token) {
      print(token); // Print the Token in Console
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Got a message whilst in the foreground!');
      print('Message data: ${message.data}');

      if (message.notification != null) {
        print('Message also contained a notification: ${message.notification}');
      }
    });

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

  Future firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    print("Handling a background message: ${message.messageId}");
  }
}
