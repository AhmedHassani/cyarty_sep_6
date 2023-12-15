import 'dart:io';

import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/controller_shared.dart';
import 'package:cyarty/l10n/extension.dart';
import 'package:cyarty/model/response/brand.dart';
import 'package:cyarty/repository/brand_repository.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CarsForRentalController extends GetxController
    with ControllerSharedMixin {
  RxList<File> files = <File>[].obs;

  RxList<Brand> brands = <Brand>[].obs;
  RxList<Models> models = <Models>[].obs;
  Rx<Brand> activeBrand = Brand().obs;
  Rx<Models> activeModel = Models().obs;

  RxString per = ''.obs;

  RxBool sending = false.obs;

  Rx<DateTime> selectedYear = DateTime.now().obs;
  RxString selectedYearString = ''.obs;

  @override
  void onInit() {
    fetchBrands();
    super.onInit();
  }

  fetchBrands() async {
    final result = await brandRepository.fetchBrands();

    result.fold((l) {}, (r) {
      print(r);
      List result = r.data;

      for (var element in result) {
        brands.add(Brand.fromJson(element));
      }
    });
  }

  setBrand(Brand? brand) {
    print(brand);
    models.value = brand!.models!;
    activeBrand.value = brand;
  }

  setPer(String? value) {
    per.value = value!;
    print(value);
  }

  setModels(Models? model) {
    activeModel.value = model!;
  }

  Future uploadImages() async {
    try {
      List<XFile> images = await ImagePicker().pickMultiImage();
      Get.back();
      selectedFiles(images);
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
      Get.back();
    }
  }

  Future<void> uploadImages2(BuildContext context) {
    return uploadImagesBase(context: context, files: files);
  }

  Future<List<File>> selectedFiles(BuildContext context, List<XFile> images) {
    return selectedFilesBase(context, images, files);
  }

  Future<void> postData(
    BuildContext context,
    String content,
    int price,
    int year,
    String color,
  ) async {
    sending.value = true;

    if (files.isEmpty) {
      showError(context: context, message: context.l10n.uploadOneImageValidation,);
      sending.value = false;
    } else {
      final result = await postRepository.postCarForRent(
        content,
        price,
        activeBrand.value.id!,
        activeModel.value.id!,
        year,
        color,
        per.value,
        files,
      );

      result.fold((l) {
        sending.value = false;
        print(l);
        showError(context: context, message: l.message);
      }, (r) {
        sending.value = false;
        showSuccess(
          context: context,
          message: context.l10n.postAddedSuccessfully,
        );
        Get.offAll(() => const TapsPage());
      });
    }
  }

  removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }

  selectToYear(DateTime dateTime) {
    selectedYear.value = dateTime;
    selectedYearString.value = dateTime.year.toString();
  }
}
