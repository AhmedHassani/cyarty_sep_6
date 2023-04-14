import 'dart:io';

import 'package:cyarty/config/constant.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/home/home.dart';

showError(String message) {
  Get.snackbar(
    'error',
    message,
    snackPosition: SnackPosition.BOTTOM,
  );
}

var idOfDevice;
void getInfoDevice() async {
  Map? info;

  final devoceInfoPlugin = DeviceInfoPlugin();
  final result = await devoceInfoPlugin.deviceInfo;
  // ignore: deprecated_member_use
  info = result.toMap();

  if (Platform.isAndroid) {
    idOfDevice = info['id'];
    print('android id = ${info['id']}');
  } else if (Platform.isIOS) {
    idOfDevice = info['identifierForVendor'];
    print('ios id = ${info['identifierForVendor']}');
  }
}

showSuccess(String message) {
  Get.snackbar(
    'info',
    message,
    backgroundColor: Colors.green,
    colorText: Colors.white,
    snackPosition: SnackPosition.BOTTOM,
  );
}

showDialogUser() {
  Get.defaultDialog(
    radius: 10,
    content: SizedBox(
      width: 380,
      height: 86,
      child: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please sign in to continue using this feature.'.tr,
              style: TextStyle(fontSize: 15, color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                InkWell(
                  child: Container(
                    width: 100,
                    height: 32,
                    decoration: BoxDecoration(
                      color: secondaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'LOGIN'.tr,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  onTap: () {
                    Get.to(const HomePage());
                  },
                ),
                const SizedBox(width: 10),
                InkWell(
                  child: Container(
                    width: 100,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        'Cancel'.tr,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    title: 'Warning'.tr,
    titleStyle: const TextStyle(color: Colors.black, fontSize: 17),
  );
}
