import "package:cyarty/app.dart";
import "package:cyarty/common_lib.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:shared_preferences/shared_preferences.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  _initFirebaseMessaging();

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
