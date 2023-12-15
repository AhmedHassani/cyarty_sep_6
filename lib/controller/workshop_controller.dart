import "dart:io";

import "package:cyarty/config/functions.dart";
import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_native_image/flutter_native_image.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";

class WorkshopController extends GetxController {
  RxList<File> files = <File>[].obs;
  RxBool sending = false.obs;

  Future uploadImages(BuildContext context) async {
    try {
      List<XFile> images = await ImagePicker().pickMultiImage();
      Get.back();
      selectedFiles(context, images);
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
      Get.back();
    }
  }

  Future<void> uploadImages2(BuildContext context) async {
    try {
      final element = await ImagePicker().pickImage(source: ImageSource.camera);
      const int maxFiles = 4;

      if (files.length > maxFiles) {
        Get.back();

        showError(
          context: context,
          message: context.l10n.maxFilesValidation(maxFiles),
        );
      } else {
        File image = File(element!.path);
        final filePath = image.absolute.path;

        final compressedFile = await FlutterNativeImage.compressImage(
          filePath,
          quality: 80,
        );
        files.add(compressedFile);
        Get.back();
      }
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
      Get.back();
    }
  }

  Future<List<File>> selectedFiles(
    BuildContext context,
    List<XFile> images,
  ) async {
    const maxFiles = 4;
    if (images.length > maxFiles ||
        files.length > maxFiles ||
        files.length + images.length > maxFiles) {
      showError(
        context: context,
        message: context.l10n.maxFilesValidation(maxFiles),
      );
    } else {
      for (var element in images) {
        File image = File(element.path);
        final filePath = image.absolute.path;

        final compressedFile = await FlutterNativeImage.compressImage(
          filePath,
          quality: 80,
        );
        files.add(compressedFile);
      }
    }
    return files;
  }

  Future<void> postData(
    BuildContext context,
    String content,
  ) async {
    sending.value = true;
    if (files.isEmpty) {
      sending.value = false;
      showError(context: context, message: "ارفق صورة واحدة على الاقل");
    } else {
      final result = await postRepository.postWorkshops(content, files);

      result.fold((l) {
        sending.value = false;
        print(l);
        showError(context: context, message: l.message);
      }, (r) {
        sending.value = false;
        showSuccess(context: context, message: "تم اضافة المنشور بنجاح ");
        Get.offAll(() => const TapsPage());
      });
    }
  }

  void removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }
}
