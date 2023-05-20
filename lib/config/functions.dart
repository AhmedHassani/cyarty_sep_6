import 'dart:io';

import 'package:cyarty/config/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:unique_identifier/unique_identifier.dart';
import 'package:path_provider/path_provider.dart';

import '../views/login/login.dart';

showError(String message) {
  Get.snackbar(
    'error',
    message,
    snackPosition: SnackPosition.BOTTOM,
  );
}

String? identifier;
Future<void> initUniqueIdentifierState() async {
  try {
    identifier = await UniqueIdentifier.serial;
    print('=========id ===$identifier');
  } on PlatformException {
    identifier = 'Failed to get Unique Identifier';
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
      width: 300,
      height: 98,
      child: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please sign in to continue using this feature.'.tr,
              style: TextStyle(fontSize: 17, color: Colors.grey[700]),
            ),
            const SizedBox(height: 24),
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
                    Get.to(LoginPage());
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

Future<File> compressImage(File file) async {
  final compressedFile = await FlutterImageCompress.compressWithFile(
      file.absolute.path,
      minHeight: 1920,
      minWidth: 1080,
      quality: 80,
      format: CompressFormat.png);

  return File.fromRawPath(compressedFile!);
}
