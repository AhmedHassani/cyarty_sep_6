import "package:cyarty/common_lib.dart";
import "package:cyarty/gen/fonts.gen.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";

class MainTheme {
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

  ThemeData _build({
    required Color scaffoldBackgroundColor,
    required ColorScheme colorScheme,
  }) {
    _buildEasyLoadingTheme();

    final theme = ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      brightness: colorScheme.brightness,
      filledButtonTheme: _buildFilledButtonTheme(),
      inputDecorationTheme: _buildInputDecorationTheme(colorScheme),
      colorScheme: colorScheme,
    );

    final textTheme = theme.textTheme.apply(
      fontFamily: FontFamily.montserrat,
    );
    return theme.copyWith(
      textTheme: textTheme.copyWith(
        titleMedium: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }

  FilledButtonThemeData _buildFilledButtonTheme() {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  InputDecorationTheme _buildInputDecorationTheme(ColorScheme colorScheme) {
    return InputDecorationTheme(
      labelStyle: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 16),
      prefixIconColor: colorScheme.onSurface,
      iconColor: colorScheme.onSurface,
      suffixIconColor: colorScheme.onSurface,
      filled: true,
      fillColor: colorScheme.surface,
      hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
      border: outline,
      enabledBorder: outline,
      errorBorder: outline,
      focusedBorder: outline,
      disabledBorder: outline,
    );
  }

  static final OutlineInputBorder outline = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.0),
    borderSide: const BorderSide(width: 1),
  );

  ThemeData buildDark() {
    return _build(
      scaffoldBackgroundColor: const Color(0xFF0F1113),
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF2D3742),
        onPrimary: Colors.white,
        secondary: Color(0xff004ABC),
        onSecondary: Colors.white,
        error: Colors.red,
        onError: Colors.white,
        background: Color(0xff252B32),
        onBackground: Colors.white,
        surface: Color(0xff252B32),
        onSurface: Colors.white,
        onSurfaceVariant: Colors.grey,
        surfaceVariant: Color(0xff252B32),
        outline: Colors.white,
        outlineVariant: Color(0xff707070),
      ),
    );
  }

  ThemeData buildLight() {
    return _build(
      scaffoldBackgroundColor: const Color(0xffE8ECF0),
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xff252B32),
        onPrimary: Colors.white,
        secondary: Color(0xff004ABC),
        onSecondary: Colors.white,
        error: Colors.red,
        onError: Colors.white,
        background: Colors.white,
        onBackground: Color(0xff252B32),
        surface: Colors.white,
        onSurface: Color(0xff252B32),
        onSurfaceVariant: Colors.grey,
        surfaceVariant: Color(0xffEFF3F8),
        outline: Colors.black,
        outlineVariant: Color(0xff707070),
      ),
    );
  }
}

final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
);
final OutlineInputBorder border = OutlineInputBorder(
  borderSide: const BorderSide(width: 0, color: Colors.transparent),
  borderRadius: BorderRadius.circular(16.0),
);
