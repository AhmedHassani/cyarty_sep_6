import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/auth_controller.dart";
import "package:cyarty/theme.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

import "views/tabs/tabs.dart";

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final authController = Get.find<AuthController>();
  final settingBox = Get.find<Box>(tag: settingsTag);

  final theme = MainTheme();

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(settingBox.get("lang", defaultValue: "ar")),
      navigatorKey: navigatorKey,
      title: "Cyerty",
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: theme.buildLight(),
      darkTheme: theme.buildDark(),
      home: const MainPage(),
      builder: EasyLoading.init(),
    );
  }
}
