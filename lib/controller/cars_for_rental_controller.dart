import 'dart:io';

import 'package:cyarty/config/functions.dart';
import 'package:cyarty/model/response/brand.dart';
import 'package:cyarty/repository/brand_repository.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CarsForRentalController extends GetxController {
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

      if (images.length > 4) {
        Get.back();
        showError('لا يمكنك اختيار اكثر من 4 صور');
      } else {
        Get.back();
        selectedFiles(images);
      }
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
      Get.back();
    }
  }

  Future uploadImages2() async {
    try {
      XFile? images = await ImagePicker().pickImage(source: ImageSource.camera);

      if (files.length > 4) {
        showError('لا يمكنك اختيار اكثر من 4 صور');
      } else {
        files.add(File(images!.path));
      }

      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
      Get.back();
    }
  }

  List<File> selectedFiles(List<XFile> images) {
    for (var element in images) {
      if (files.length > 4 && images.length > 4) {
        showError('لا يمكنك اختيار اكثر من 4 صور');
      } else {
        files.add(File(element.path));
      }
    }
    return files;
  }

  postData(String content, int price, int year, String color) async {
    sending.value = true;

    if (files.isEmpty) {
      showError('ارفق صورة واحدة على الاقل');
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

  removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }

  selectToYear(DateTime dateTime) {
    selectedYear.value = dateTime;
    selectedYearString.value = dateTime.year.toString();
  }
}
