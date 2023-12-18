import "dart:io";

import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/controller_shared.dart";
import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/repository/brand_repository.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";

class CarForSaleController extends GetxController with ControllerSharedMixin {
  final files = <File>[].obs;

  final brands = <BrandModel>[].obs;
  final models = <CarModelsModel>[].obs;
  final activeBrand = BrandModel.fake.obs;
  final activeModel = CarModelsModel.fake.obs;

  final selectedYear = DateTime.now().obs;
  final selectedYearString = "".obs;

  RxBool sending = false.obs;
  @override
  void onInit() {
    fetchBrands();
    super.onInit();
  }

  Future<void> fetchBrands() async {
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

  void setModels(CarModelsModel? model) {
    activeModel.value = model!;
  }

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

  Future<void> uploadImages2(BuildContext context) {
    return uploadImagesBase(context: context, files: files);
  }

  Future<List<File>> selectedFiles(BuildContext context, List<XFile> images) {
    return selectedFilesBase(context, images, files);
  }

  Future<void> postData({
    required BuildContext context,
    required String content,
    required int price,
    required int year,
    required String color,
    required int distance,
  }) async {
    sending.value = true;
    if (files.isEmpty) {
      showError(
        context: context,
        message: context.l10n.uploadOneImageValidation,
      );
      sending.value = false;
    } else {
      final result = await postRepository.postCarForSale(
        content,
        price,
        activeBrand.value.id,
        activeModel.value.id,
        year,
        color,
        distance,
        files,
      );
      result.fold((l) {
        sending.value = false;
        showError(context: context, message: l.message);
      }, (r) {
        sending.value = false;
        print(r);
        showSuccess(
          context: context,
          message: context.l10n.postAddedSuccessfully,
        );
        Get.offAll(() => const MainPage());
      });
    }
  }

  void selectToYear(DateTime dateTime) {
    selectedYear.value = dateTime;
    selectedYearString.value = dateTime.year.toString();
  }

  void removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }
}
