import "package:cyarty/common_lib.dart";
import "package:cyarty/theme.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";

import "views/tabs/main_page.dart";

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final theme = MainTheme();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // TODO: settings for navigatorKey
      navigatorKey: navigatorKey,
      title: "Cyerty",
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: theme.buildLight(),
      darkTheme: theme.buildDark(),
      home: const MainPage(),
      builder: EasyLoading.init(),
    );
  }
}
