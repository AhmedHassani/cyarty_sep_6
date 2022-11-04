import 'package:cyarty/views/home/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'config/constant.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: primaryColor,
        primarySwatch: Colors.blue,
        fontFamily: 'MONTSERRAT',
      ),
      home: HomePage(),
    );
  }
}
