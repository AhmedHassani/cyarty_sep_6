import "package:cyarty/common_lib.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "src/settings/settings_provider.dart";
import 'src/main_page.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MainApp extends HookConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsPreferenceProvider);

    final theme = MainTheme();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: settings.locale,
      navigatorKey: navigatorKey,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: settings.themeMode,
      theme: theme.buildLight(),
      darkTheme: theme.buildDark(),
      home: const MainPage(),
      builder: EasyLoading.init(),
    );
  }
}
