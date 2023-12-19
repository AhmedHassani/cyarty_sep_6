import "package:cyarty/app.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/auth_controller.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/controller/login_controller.dart";
import "package:cyarty/database/user.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:shared_preferences/shared_preferences.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  await _initHive();
  _initFirebaseMessaging();
  _initControllers();

  final sharedPreferences = await SharedPreferences.getInstance();
  final deviceId = await initUniqueIdentifierState();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        getDeviceIdProvider.overrideWithValue(deviceId),
      ],
      child: const MainApp(),
    ),
  );
}

_initControllers() {
  Get.put(InitializeController());
  Get.put(AuthController());
  Get.put(LoginController());
}

Future<void> _initHive() async {
  await Hive.initFlutter();
  Hive.registerAdapter(UserResultAdapter());

  Get.put<Box>(await Hive.openBox(settingsTag), tag: settingsTag);
  Get.put<Box>(await Hive.openBox(tokenTag), tag: tokenTag);

  Get.put<Box>(await Hive.openBox(userTag), tag: userTag);
  await Hive.openBox("persons");
}

void _initFirebaseMessaging() {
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
  FirebaseMessaging.onMessage.listen((message) {
    if (message.notification != null) {}
  });
}
