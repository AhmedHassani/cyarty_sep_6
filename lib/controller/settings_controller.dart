import 'package:cyarty/config/constant.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../core/network_manager.dart';

class SettingsController extends GetxController {
  RxString active_lang = 'ar'.obs;
  Box settingBox = Get.find<Box>(tag: settingsPrefKey);

  @override
  void onInit() {
    active_lang.value = settingBox.get('lang', defaultValue: 'ar');
    super.onInit();
  }

  changeLanguage(String val) async {
    if (val == 'en') {
      Get.updateLocale(const Locale('en'));
      active_lang.value = 'en';
      settingBox.put('lang', 'en');
      await Network.initializeInterceptors().then((value) async {});
    } else {
      Get.updateLocale(const Locale('ar'));
      active_lang.value = 'ar';
      settingBox.put('lang', 'ar');
      await Network.initializeInterceptors().then((value) async {});
    }
  }
}
