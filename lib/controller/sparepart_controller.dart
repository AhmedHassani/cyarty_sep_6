import "dart:io";

import "package:cyarty/config/functions.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/repository/brand_repository.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_native_image/flutter_native_image.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";

class SparePartController extends GetxController {
  final files = <File>[].obs;

  final brands = <BrandModel>[].obs;
  final models = <CarModelsModel>[].obs;
  final activeBrand = BrandModel.fake.obs;
  final activeModel = CarModelsModel.fake.obs;

  final selectedYear = DateTime.now().obs;
  final selectedYearString = "".obs;

  final selectedToYear = DateTime.now().obs;
  final selectedToYearString = "".obs;

  RxString status = "".obs;
  RxBool sending = false.obs;
  @override
  void onInit() {
    fetchBrands();
    super.onInit();
  }

  void fetchBrands() async {
    final result = await brandRepository.fetchBrands();

    result.fold((l) {}, (r) {
      print(r);
      List result = r.data;

      for (var element in result) {
        brands.add(BrandModel.fromJson(element));
      }
    });
  }

  void setBrand(BrandModel? brand) {
    print(brand);
    models.value = brand!.models;
    activeBrand.value = brand;
  }

  void setStatus(String? statusVal) {
    print(status);
    status.value = statusVal!;
  }

  void setModels(CarModelsModel? model) {
    activeModel.value = model!;
  }

  Future uploadImages(BuildContext context) async {
    try {
      final images = await ImagePicker().pickMultiImage();
      Get.back();
      selectedFiles(context, images);
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
      Get.back();
    }
  }

  Future uploadImages2(BuildContext context) async {
    try {
      const int maxFiles = 4;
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
    int yearFrom,
    int yearTo,
  ) async {
    sending.value = true;

    if (files.isEmpty) {
      sending.value = false;
      showError(context: context, message: "ارفق صورة واحدة على الاقل");
    } else {
      final result = await postRepository.postSparePart(
        content,
        price,
        status.value,
        activeBrand.value.id,
        activeModel.value.id,
        yearFrom,
        yearTo,
        files,
      );
      result.fold((l) {
        sending.value = false;
        print(l);
        showError(context: context, message: l.message);
      }, (r) {
        sending.value = false;
        showSuccess(context: context, message: "تم اضافة المنشور بنجاح ");
        Get.offAll(() => const MainPage());
      });
    }
  }

  void selectFromYear(DateTime dateTime) {
    selectedYear.value = dateTime;
    selectedYearString.value = dateTime.year.toString();
  }

  void selectToYear(DateTime dateTime) {
    selectedToYear.value = dateTime;
    selectedToYearString.value = dateTime.year.toString();
  }

  void removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }
}
