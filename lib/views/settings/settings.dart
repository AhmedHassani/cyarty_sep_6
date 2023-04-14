import 'package:cyarty/controller/settings_controller.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SettingsPage extends StatelessWidget {
  final lang = ['ar', 'en'];
  SettingsController settingsController =
      Get.put<SettingsController>(SettingsController());

  SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: const Color(0xffE8ECF0),
        drawer: Drawer(
            child: CustomDrawer(
                active: "Settings") // Populate the Drawer in the next step.
            ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              TopBar(),
              const Gap(25),
              Container(
                height: size.height * 0.065,
                width: size.width,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'language_select'.tr,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    Obx(
                      () => DropdownButton(
                        // Initial Value
                        value: settingsController.active_lang.value,

                        // Down Arrow Icon
                        icon: const Icon(Icons.keyboard_arrow_down),

                        // Array list of items
                        items: lang.map((String items) {
                          return DropdownMenuItem(
                            value: items,
                            child: Text(items),
                          );
                        }).toList(),
                        // After selecting the desired option,it will
                        // change button value to selected value
                        onChanged: (newValue) {
                          settingsController.changeLanguage(newValue!);
                        },
                      ),
                    ),
                  ],
                ),
              )
            ]),
          ),
        ));
  }
}
