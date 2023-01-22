import 'package:cyarty/core/init_app.dart';
import 'package:cyarty/myapp.dart';

import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

const kReleaseMode = true;
main() async {
  await InitApp.init_db();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MyApp(), // Wrap your app
    ),
  );
}
