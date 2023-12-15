import 'dart:io';

import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/database/user.dart';
import 'package:cyarty/model/request/profile_request.dart';
import 'package:cyarty/model/response/city.dart';
import 'package:cyarty/model/response/governorate.dart';
import 'package:cyarty/model/response/service_type.dart';
import 'package:cyarty/repository/profile_repository.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  Rx<TextEditingController> fullNameProfileController =
      TextEditingController().obs;
  Rx<TextEditingController> emailProfileController =
      TextEditingController().obs;
  Rx<TextEditingController> phoneController = TextEditingController().obs;
  Rx<TextEditingController> serviceController = TextEditingController().obs;
  Rx<TextEditingController> addressController = TextEditingController().obs;
  Rx<TextEditingController> descriptionController = TextEditingController().obs;
  RxList<ServiceType> serviceTypes = <ServiceType>[].obs;
  RxList<Governorate> governorates = <Governorate>[].obs;
  RxList<City> city = <City>[].obs;
  RxList<File> files = <File>[].obs;
  RxBool isLoading = false.obs;

  RxInt activeServiceType = 0.obs;
  RxInt activeServiceGovernante = 0.obs;
  RxInt activeServiceCity = 0.obs;
  RxInt active = 0.obs;
  Box users = Get.find<Box>(tag: userTag);

  @override
  void onInit() {
    UserResult userResult = users.get('user');

    fullNameProfileController.value.text = userResult.name;
    phoneController.value.text = userResult.phone;
    fetchAllGovernantes();
    fetchAllServiceTypes();
    super.onInit();
  }

  fetchAllServiceTypes() async {
    isLoading.value = true;
    final response = await profileRepository.fetchFields();
    response.fold((l) {
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      final data = r.data;

      for (var element in data['data']) {
        serviceTypes.add(ServiceType.fromMap(element));
      }
    });
  }

  fetchAllGovernantes() async {
    isLoading.value = true;
    final response = await profileRepository.fetchGovernorates();
    response.fold((l) {
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      final data = r.data;

      for (var element in data['data']) {
        governorates.add(Governorate.fromMap(element));
      }
    });
  }

  setServiceType(ServiceType? serviceType) {
    activeServiceType.value = serviceType!.id;
  }

  setCity(Governorate? governorate) {
    city.clear();
    city.value = governorate!.cities;
    activeServiceGovernante.value = governorate.id;
  }

  setServiceCity(City? city) {
    activeServiceCity.value = city!.id;
  }

  updateActive(int index) {
    if (index == 2) {
      showError(context: context, message: 'شلونة الحجي');
    }
  }

  Future uploadImages() async {
    try {
      List<XFile> images = await ImagePicker().pickMultiImage();
      selectedFiles(images);
      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  Future uploadImages2() async {
    try {
      XFile? images = await ImagePicker().pickImage(source: ImageSource.camera);
      files.add(File(images!.path));
      Get.back();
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

  updateProfile() async {
    UserResult userResult = users.get('user');

    Get.defaultDialog(
      title: '',
      content: const Center(child: CircularProgressIndicator()),
    );
    final result = await profileRepository.updateProfile(
        ProfileRequest(
            name: fullNameProfileController.value.text,
            serviceName: serviceController.value.text,
            serviceGovernorateID: activeServiceGovernante.value.toString(),
            serviceCityID: activeServiceCity.value.toString(),
            serviceAddress: addressController.value.text,
            serviceDescription: descriptionController.value.text,
            serviceTypeID: activeServiceType.value.toString(),
            servicePhone: phoneController.value.text,
            serviceImages: files),
        userResult.id.toString());
    result.fold((l) {
      Get.back();

      showError(context: context, message: l.message);
      if (l.errors.isNotEmpty) {
        l.errors.forEach((key, value) {
          Get.snackbar(
            'خطآ',
            value.first,
            snackPosition: SnackPosition.BOTTOM,
          );
        });
      }
    }, (r) {
      Get.back();
      if (r.data['success']) {
        Get.offAll(() => const PostsPage());
      }

      print(r.data);
    });
  }
}
