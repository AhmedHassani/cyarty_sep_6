import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/views/home/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'config/constant.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});
  AuthController authController = Get.find<AuthController>();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // navigatorKey: alice.getNavigatorKey(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: primaryColor,
        primarySwatch: Colors.blue,
        fontFamily: 'MONTSERRAT',
      ),
      home: authController.getFirst(),
    );
  }
}
