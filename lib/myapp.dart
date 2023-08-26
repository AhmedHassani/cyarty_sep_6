import 'package:cyarty/controller/binding.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import 'config/constant.dart';
import 'config/translate.dart';
import 'views/tabs/tabs.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});
  AuthController authController = Get.find<AuthController>();
  Box settingBox = Get.find<Box>(tag: SETTINGS);
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: alice.getNavigatorKey(),
      translations: Languages(),
      initialBinding: MyBinding(),
      debugShowCheckedModeBanner: false,
      title: 'Cyerty',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primarySwatch: Colors.blue,
        fontFamily: 'MONTSERRAT',
      ),
      locale: Locale(
        settingBox.get('lang', defaultValue: 'ar'),
      ),
      home: const TapsPage(),
      builder: EasyLoading.init(),
    );
  }
}
