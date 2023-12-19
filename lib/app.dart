import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/auth_controller.dart";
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
      home: const MainPage(),
      builder: EasyLoading.init(),
    );
  }
}

class MainTheme {
  ThemeData buildLight() => build(Brightness.light);

  void _buildEasyLoadingTheme() {
    EasyLoading.instance
      ..displayDuration = const Duration(seconds: 2)
      ..indicatorType = EasyLoadingIndicatorType.fadingCircle
      ..loadingStyle = EasyLoadingStyle.dark
      ..indicatorSize = 45.0
      ..radius = 10.0
      ..progressColor = Colors.yellow
      ..backgroundColor = Colors.green
      ..indicatorColor = Colors.yellow
      ..textColor = Colors.yellow
      ..maskColor = Colors.blue.withOpacity(0.5)
      ..userInteractions = true
      ..dismissOnTap = false;
  }

  ThemeData build(Brightness brightness) {
    _buildEasyLoadingTheme();

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: const Color(0xff252B32),
      onPrimary: Colors.white,
      secondary: const Color(0xff004ABC),
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      background: const Color(0xffE8ECF0),
      onBackground: const Color(0xff252B32),
      surface: Colors.white,
      onSurface: const Color(0xff252B32),
      onSurfaceVariant: Colors.grey,
      surfaceVariant: const Color(0xffEFF3F8),
      outline: Colors.black,
      outlineVariant: const Color(0xff707070),
    );

    return ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: const Color(0xffE8ECF0),
      fontFamily: "MONTSERRAT",
      brightness: brightness,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: inputDecorationTheme(colorScheme),
      colorScheme: colorScheme,
    );
  }

  InputDecorationTheme inputDecorationTheme(ColorScheme colorScheme) {
    return InputDecorationTheme(
      // labelStyle: TextStyle(
      //   color: colorScheme.onSurfaceVariant,
      //   fontSize: 16,
      // ),
      prefixIconColor: colorScheme.onSurface,
      iconColor: colorScheme.onSurface,
      suffixIconColor: colorScheme.onSurface,
      filled: true,
      fillColor: Colors.white,
      hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
      border: outline,
      enabledBorder: outline,
      errorBorder: outline,
      focusedBorder: outline,
      disabledBorder: outline,
    );
  }
}
