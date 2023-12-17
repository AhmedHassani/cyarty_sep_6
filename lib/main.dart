import "package:cyarty/app.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/auth_controller.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/controller/login_controller.dart";
import "package:cyarty/database/user.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/material.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:shared_preferences/shared_preferences.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await initUniqueIdentifierState();
  await Hive.initFlutter();

  EasyLoading.instance
    ..displayDuration = const Duration(seconds: 2)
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

  FirebaseMessaging.instance.subscribeToTopic("all");
  FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
  FirebaseMessaging.instance.getToken().then((token) {});
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    if (message.notification != null) {}
  });

  Hive.registerAdapter(UserResultAdapter());

  Get.put<Box>(await Hive.openBox(settingsTag), tag: settingsTag);
  Get.put<Box>(await Hive.openBox(tokenTag), tag: tokenTag);

  Get.put<Box>(await Hive.openBox(userTag), tag: userTag);
  await Hive.openBox("persons");

  Get.put(InitializeController());
  Get.put(AuthController());
  Get.put(LoginController());

  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: const MainApp(),
    ),
  );
}
