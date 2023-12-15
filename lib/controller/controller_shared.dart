import "dart:io";

import "package:cyarty/config/functions.dart";
import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_native_image/flutter_native_image.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";

mixin ControllerSharedMixin {
  Future<void> uploadImagesBase({
    required BuildContext context,
    required RxList<File> files,
  }) async {
    try {
      final element = await ImagePicker().pickImage(source: ImageSource.camera);

      const maxFiles = 4;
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

  Future<List<File>> selectedFilesBase(
    BuildContext context,
    List<XFile> images,
    RxList<File> files,
  ) async {
    const int maxImages = 4;

    if (images.length > maxImages ||
        files.length > maxImages ||
        files.length + images.length > maxImages) {
      showError(
        context: context,
        message: context.l10n.maxFilesValidation(maxImages),
      );
    } else {
      for (var element in images) {
        File image = File(element.path);
        final filePath = image.absolute.path;

        File compressedFile = await FlutterNativeImage.compressImage(
          filePath,
          quality: 80,
        );
        files.add(compressedFile);
      }
    }
    return files;
  }
}
