import 'dart:io';

import 'package:cyarty/config/functions.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class WorkshopController extends GetxController {
  RxList<File> files = <File>[].obs;
  RxBool sending = false.obs;
  Future uploadImages() async {
    try {
      List<XFile> images = await ImagePicker().pickMultiImage();
      selectedFiles(images);
      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
      Get.back();
    }
  }

  Future uploadImages2() async {
    try {
      XFile? element =
          await ImagePicker().pickImage(source: ImageSource.camera);

      if (files.length < 4) {
        files.add(await compressImage(File(element!.path)));
      } else {
        showError('لا يمكنك اختيار اكثر من 4 صور');
      }

      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
      Get.back();
    }
  }

  Future<List<File>> selectedFiles(List<XFile> images) async {
    for (var element in images) {
      if (files.length < 4) {
        files.add(await compressImage(File(element.path)));
      } else {
        showError('لا يمكنك اختيار اكثر من 4 صور');
      }
    }
    return files;
  }

  postData(String content) async {
    sending.value = true;
    if (files.isEmpty) {
      sending.value = false;
      showError('ارفق صورة واحدة على الاقل');
    } else {
      final result = await postRepository.postWorkshops(content, files);

      result.fold((l) {
        sending.value = false;
        print(l);
        showError(l.message);
      }, (r) {
        sending.value = false;
        showSuccess('تم اضافة المنشور بنجاح ');
        Get.offAll(() => const TapsPage());
      });
    }
  }

  removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }
}
