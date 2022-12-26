import 'dart:io';

import 'package:cyarty/config/functions.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class RoadAssistantController extends GetxController {
  RxList<File> files = <File>[].obs;
  RxBool sending = false.obs;
  Future uploadImages() async {
    try {
      List<XFile> images = await ImagePicker().pickMultiImage();
      print(selectedFiles(images));
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  List<File> selectedFiles(List<XFile> images) {
    for (var element in images) {
      files.add(File(element.path));
    }
    return files;
  }

  postData(String content, int price) async {
    sending.value = true;
    if (files.isEmpty) {
      showError('ارفق صورة واحدة على الاقل');
      sending.value = false;
    } else {
      final result =
          await postRepository.postRoadAssistant(content, price, files);

      result.fold((l) {
        sending.value = false;
        showError(l.message);
      }, (r) {
        sending.value = false;
        showSuccess('تم اضافة المنشور بنجاح ');
        Get.offAll(() => TapsPage());
      });
    }
  }
}
