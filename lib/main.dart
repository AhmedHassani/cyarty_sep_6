import 'package:cyarty/core/init_app.dart';
import 'package:cyarty/myapp.dart';

import 'package:flutter/material.dart';

main() async {
  await InitApp.init_db();
  runApp(const MyApp());
}
