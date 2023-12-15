import "package:cyarty/config/constant.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

import "../core/network_manager.dart";

class SettingsController extends GetxController {
  final activeLang = "ar".obs;
  final settingBox = Get.find<Box>(tag: settingsTag);

  @override
  void onInit() {
    activeLang.value = settingBox.get("lang", defaultValue: "ar");
    super.onInit();
  }

  Future<void> changeLanguage(String val) async {
    if (val == "en") {
      Get.updateLocale(const Locale("en"));
      activeLang.value = "en";
      settingBox.put("lang", "en");
      await Network.initializeInterceptors().then((value) async {});
    } else {
      Get.updateLocale(const Locale("ar"));
      activeLang.value = "ar";
      settingBox.put("lang", "ar");
      await Network.initializeInterceptors().then((value) async {});
    }
  }
}
