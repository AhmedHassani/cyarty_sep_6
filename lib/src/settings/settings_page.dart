import "package:cyarty/common_lib.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "settings_provider.dart";

@RoutePage()
class SettingsPage extends HookWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.settings),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(l10n.language),
              leading: const Icon(Icons.language_outlined),
              onTap: () {
                showLanguageDialog(context: context);
              },
            ),
            ListTile(
              title: Text(l10n.theme),
              leading: const Icon(Icons.color_lens_outlined),
              onTap: () {
                showThemeDialog(context: context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> showLanguageDialog({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      final l10n = context.l10n;

      return HookConsumer(
        builder: (context, ref, child) {
          final provider = settingsPreferenceProvider;
          final locale = ref.watch(provider).locale;


          final languages = [
            (
              locale: const Locale("en"),
              name: "English",
            ),
            (
              locale: const Locale("ar"),
              name: "العربية",
            ),
            // (
            //   locale: null,
            //   name: l10n.systemLanguage,
            // ),
          ];

          return AlertDialog(
            title: Text(l10n.language),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final language in languages)
                  RadioListTile<Locale>(
                    value: language.locale,
                    groupValue: locale,
                    onChanged: (value) {
                      ref.read(provider.notifier).setLocale(value!);
                      context.router.popForced();
                    },
                    title: Text(language.name),
                  ),
              ],
            ),
          );
        },
      );
    },
  );
}

Future<void> showThemeDialog({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (context) {
      final l10n = context.l10n;

      return HookConsumer(
        builder: (context, ref, child) {
          final provider = settingsPreferenceProvider;
          final themeMode = ref.watch(provider).themeMode;

          final themes = [
            (
              theme: ThemeMode.system,
              name: l10n.systemTheme,
            ),
            (
              theme: ThemeMode.light,
              name: l10n.lightTheme,
            ),
            (
              theme: ThemeMode.dark,
              name: l10n.darkTheme,
            ),
          ];

          return AlertDialog(
            title: Text(l10n.theme),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final theme in themes)
                  RadioListTile<ThemeMode>(
                    value: theme.theme,
                    groupValue: themeMode,
                    onChanged: (value) {
                      ref.read(provider.notifier).setThemeMode(value!);
                      context.router.popForced();
                    },
                    title: Text(theme.name),
                  ),
              ],
            ),
          );
        },
      );
    },
  );
}
