import 'dart:io';

import 'package:cyarty/config/functions.dart';
import 'package:cyarty/model/response/brand.dart';
import 'package:cyarty/repository/brand_repository.dart';
import 'package:cyarty/repository/post_repository.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CarForSaleController extends GetxController {
  RxList<File> files = <File>[].obs;

  RxList<Brand> brands = <Brand>[].obs;
  RxList<Models> models = <Models>[].obs;
  Rx<Brand> activeBrand = Brand().obs;
  Rx<Models> activeModel = Models().obs;

  Rx<DateTime> selectedYear = DateTime.now().obs;
  RxString selectedYearString = ''.obs;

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

  Future uploadImages2() async {
    try {
      XFile? element =
          await ImagePicker().pickImage(source: ImageSource.camera);

      if (files.length > 4) {
        Get.back();

        showError('لا يمكنك اختيار اكثر من 4 صور');
      } else {
        File image = File(element!.path);
        final filePath = image.absolute.path;
        // Create output file path
        // eg:- "Volume/VM/abcd_out.jpeg"

        ImageProperties properties =
            await FlutterNativeImage.getImageProperties(filePath);
        File compressedFile = await FlutterNativeImage.compressImage(
          filePath,
          quality: 80,
        );
        files.add(compressedFile);
        Get.back();
      }
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
      Get.back();
    }
  }

  Future<List<File>> selectedFiles(List<XFile> images) async {
    if (images.length > 4 ||
        files.length > 4 ||
        files.length + images.length > 4) {
      showError('لا يمكنك اختيار اكثر من 4 صور');
    } else {
      for (var element in images) {
        File image = File(element.path);
        final filePath = image.absolute.path;
 
        ImageProperties properties =
            await FlutterNativeImage.getImageProperties(filePath);
        File compressedFile = await FlutterNativeImage.compressImage(
          filePath,
          quality: 80,
        );
        files.add(compressedFile);
      }
    }
    return files;
  }

  postData(
    String content,
    int price,
    int year,
    String color,
    int distance,
  ) async {
    sending.value = true;
    if (files.isEmpty) {
      showError('ارفق صورة واحدة على الاقل');
      sending.value = false;
    } else {
      final result = await postRepository.postCarForSale(
          content,
          price,
          activeBrand.value.id!,
          activeModel.value.id!,
          year,
          color,
          distance,
          files);
      result.fold((l) {
        sending.value = false;
        showError(l.message);
      }, (r) {
        sending.value = false;
        print(r);
        showSuccess('تم اضافة المنشور بنجاح ');
        Get.offAll(() => const TapsPage());
      });
    }
  }

  selectToYear(DateTime dateTime) {
    selectedYear.value = dateTime;
    selectedYearString.value = dateTime.year.toString();
  }

  removeImage(int index) {
    files.removeAt(index);
    Get.back();
  }
}
