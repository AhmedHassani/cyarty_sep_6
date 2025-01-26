import "package:cyarty/common_lib.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "l10n/app_localizations.dart";
import "src/settings/settings_provider.dart";

class MainApp extends HookConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsPreferenceProvider);

    final theme = MainTheme();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: ref.read(appRouterProvider).config(),
      locale: settings.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: settings.themeMode,
      theme: theme.buildLight(),
      darkTheme: theme.buildDark(),
      builder: EasyLoading.init(),
    );
  }
}
