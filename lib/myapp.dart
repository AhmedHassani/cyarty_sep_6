import "package:cyarty/controller/auth_controller.dart";
import "package:cyarty/controller/binding.dart";
import "package:cyarty/l10n/lib.dart";
import "package:flutter/material.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

import "config/constant.dart";
import "views/tabs/tabs.dart";

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final authController = Get.find<AuthController>();
  final settingBox = Get.find<Box>(tag: settingsTag);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // localizations
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(settingBox.get("lang", defaultValue: "ar")),
      // navigation
      navigatorKey: alice.getNavigatorKey(),
      // getx
      initialBinding: MyBinding(),
      // app
      title: "Cyerty",
      debugShowCheckedModeBanner: false,
      // theme
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primarySwatch: Colors.blue,
        fontFamily: "MONTSERRAT",
      ),
      home: const TapsPage(),
      builder: EasyLoading.init(),
    );
  }
}
