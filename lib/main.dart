import 'package:cyarty/core/init_app.dart';
import 'package:cyarty/myapp.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  await InitApp.initDB();

  runApp(
    const MyApp(), // Wrap your app
  );
}
