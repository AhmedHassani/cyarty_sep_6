import "dart:io";

import "package:cyarty/config/functions.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_native_image/flutter_native_image.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";

class RoadAssistantController extends GetxController {
  final files = <File>[].obs;
  final sending = false.obs;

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

  Future uploadImages2(BuildContext context) async {
    try {
      const maxFiles = 4;
      final element = await ImagePicker().pickImage(source: ImageSource.camera);

      if (files.length > maxFiles) {
        Get.back();

        showError(
          context: context,
          message: context.l10n.maxFilesValidation(maxFiles),
        );
      } else {
        final image = File(element!.path);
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
    int price,
  ) async {
    sending.value = true;
    if (files.isEmpty) {
      showError(context: context, message: "ارفق صورة واحدة على الاقل");
      sending.value = false;
    } else {
      final result =
          await postRepository.postRoadAssistant(content, price, files);

      result.fold((l) {
        sending.value = false;
        showError(context: context, message: l.message);
      }, (r) {
        sending.value = false;
        showSuccess(context: context, message: "تم اضافة المنشور بنجاح ");
        Get.offAll(() => const MainPage());
      });
    }
  }

  void removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }
}
