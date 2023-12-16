import "package:cyarty/config/constant.dart";
import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/views/widgets/custom_drawer.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";

class SettingsPage extends HookWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      appBar: const DefaultAppBar(),
      drawer: const Drawer(
        child: CustomDrawer(
          active: "Settings",
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox.square(dimension: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.languageSelect,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  // Obx(
                  //   () => DropdownButton(
                  //     value: settingsController.activeLang.value,
                  //     icon: const Icon(Icons.keyboard_arrow_down),
                  //     items: lang.map((String items) {
                  //       return DropdownMenuItem(
                  //         value: items,
                  //         child: Text(items),
                  //       );
                  //     }).toList(),
                  //     onChanged: (newValue) {},
                  //   ),
                  // ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
