import "package:cyarty/common_lib.dart";
import "package:cyarty/theme.dart";
import "package:cyarty/views/login/settings_provider.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "views/tabs/main_page.dart";

class MainApp extends HookConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsPreferenceProvider);

    final theme = MainTheme();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: settings.locale,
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
