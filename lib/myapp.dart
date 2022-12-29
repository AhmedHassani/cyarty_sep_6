import 'package:cyarty/config/translate.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/views/home/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import 'config/constant.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});
  AuthController authController = Get.find<AuthController>();
  Box settingBox = Get.find<Box>(tag: SETTINGS);
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // navigatorKey: alice.getNavigatorKey(),
      translations: Languages(),
      debugShowCheckedModeBanner: false,
      title: 'Cyerty',
      theme: ThemeData(
        scaffoldBackgroundColor: primaryColor,
        primarySwatch: Colors.blue,
        fontFamily: 'MONTSERRAT',
      ),
      locale: Locale(settingBox.get('lang', defaultValue: 'en')),
      home: authController.getFirst(),
    );
  }
}
