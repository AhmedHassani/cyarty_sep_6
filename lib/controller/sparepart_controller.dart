import 'dart:io';

import 'package:cyarty/config/functions.dart';
import 'package:cyarty/model/response/brand.dart';
import 'package:cyarty/repository/brand_repository.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SparePartController extends GetxController {
  RxList<File> files = <File>[].obs;

  RxList<Brand> brands = <Brand>[].obs;
  RxList<Models> models = <Models>[].obs;
  Rx<Brand> activeBrand = Brand().obs;
  Rx<Models> activeModel = Models().obs;

  Rx<DateTime> selectedYear = DateTime.now().obs;
  RxString selectedYearString = ''.obs;
  // to year
  Rx<DateTime> selectedToYear = DateTime.now().obs;
  RxString selectedToYearString = ''.obs;

  RxString status = ''.obs;
  RxBool sending = false.obs;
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

  setStatus(String? statusVal) {
    print(status);
    status.value = statusVal!;
  }

  setModels(Models? model) {
    activeModel.value = model!;
  }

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
        files.add(File(element!.path));
      } else {
        showError('لا يمكنك اختيار اكثر من 4 صور');
      }
      
      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
      Get.back();
    }
  }

  List<File> selectedFiles(List<XFile> images) {
    for (var element in images) {
      if (files.length < 4) {
        files.add(File(element.path));
      } else {
        showError('لا يمكنك اختيار اكثر من 4 صور');
      }
    }
    return files;
  }

  postData(
    String content,
    int price,
    int yearFrom,
    int yearTo,
  ) async {
    sending.value = true;

    if (files.isEmpty) {
      sending.value = false;
      showError('ارفق صورة واحدة على الاقل');
    } else {
      final result = await postRepository.postSparePart(
          content,
          price,
          status.value,
          activeBrand.value.id!,
          activeModel.value.id!,
          yearFrom,
          yearTo,
          files);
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

  selectFromYear(DateTime dateTime) {
    selectedYear.value = dateTime;
    selectedYearString.value = dateTime.year.toString();
  }

  selectToYear(DateTime dateTime) {
    selectedToYear.value = dateTime;
    selectedToYearString.value = dateTime.year.toString();
  }
    removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }

}
