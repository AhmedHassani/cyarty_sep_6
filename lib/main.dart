import "package:cyarty/core/init_app.dart";
import "package:cyarty/myapp.dart";
import "package:flutter/material.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

Future<void> main() async {
  await InitApp.initDB();

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
