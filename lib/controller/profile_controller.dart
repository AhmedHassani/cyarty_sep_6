import "dart:io";

import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/model/request/profile_request.dart";
import 'package:cyarty/model/response/governorate_details_model.dart';
import "package:cyarty/model/response/service_type_model.dart";
import "package:cyarty/repository/profile_repository.dart";
import "package:cyarty/views/posts/posts_page.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";
import "package:image_picker/image_picker.dart";

class ProfileController extends GetxController {
  final fullNameProfileController = TextEditingController().obs;
  final emailProfileController = TextEditingController().obs;
  final phoneController = TextEditingController().obs;
  final serviceController = TextEditingController().obs;
  final addressController = TextEditingController().obs;
  final descriptionController = TextEditingController().obs;
  final serviceTypes = <ServiceTypeModel>[].obs;
  final governorates = <GovernorateDetailsModel>[].obs;
  final city = <GovernorateDetailsCityModel>[].obs;
  final files = <File>[].obs;
  RxBool isLoading = false.obs;

  RxInt activeServiceType = 0.obs;
  RxInt activeServiceGovernorate = 0.obs;
  RxInt activeServiceCity = 0.obs;
  RxInt active = 0.obs;
  Box users = Get.find<Box>(tag: userTag);

  @override
  void onInit() {
    UserResult userResult = users.get("user");

    fullNameProfileController.value.text = userResult.name;
    phoneController.value.text = userResult.phone;
    fetchAllGovernorateList();
    fetchAllServiceTypes();
    super.onInit();
  }

  Future<void> fetchAllServiceTypes() async {
    isLoading.value = true;
    final response = await profileRepository.fetchFields();
    response.fold((l) {
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      final data = r.data;

      for (var element in data["data"]) {
        serviceTypes.add(ServiceTypeModel.fromJson(element));
      }
    });
  }

  Future<void> fetchAllGovernorateList() async {
    isLoading.value = true;
    final response = await profileRepository.fetchGovernorates();
    response.fold((l) {
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      final data = r.data;

      for (var element in data["data"]) {
        governorates.add(GovernorateDetailsModel.fromJson(element));
      }
    });
  }

  void setServiceType(ServiceTypeModel? serviceType) {
    activeServiceType.value = serviceType!.id;
  }

  void setCity(GovernorateDetailsModel? governorate) {
    city.clear();
    city.value = governorate!.cities;
    activeServiceGovernorate.value = governorate.id;
  }

  void setServiceCity(GovernorateDetailsCityModel? city) {
    activeServiceCity.value = city!.id;
  }

  void updateActive(
    BuildContext context,
    int index,
  ) {
    if (index == 2) {
      showError(context: context, message: "حدث خطأ");
    }
  }

  Future uploadImages() async {
    try {
      final images = await ImagePicker().pickMultiImage();
      selectedFiles(images);
      Get.back();
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
    }
  }

  Future uploadImages2() async {
    try {
      XFile? images = await ImagePicker().pickImage(source: ImageSource.camera);
      files.add(File(images!.path));
      Get.back();
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
    }
  }

  List<File> selectedFiles(List<XFile> images) {
    for (var element in images) {
      files.add(File(element.path));
    }
    return files;
  }

  Future<void> updateProfile(BuildContext context) async {
    UserResult userResult = users.get("user");

    Get.defaultDialog(
      title: "",
      content: const Center(child: CircularProgressIndicator()),
    );
    final result = await profileRepository.updateProfile(
      ProfileRequest(
        name: fullNameProfileController.value.text,
        serviceName: serviceController.value.text,
        serviceGovernorateID: activeServiceGovernorate.value.toString(),
        serviceCityID: activeServiceCity.value.toString(),
        serviceAddress: addressController.value.text,
        serviceDescription: descriptionController.value.text,
        serviceTypeID: activeServiceType.value.toString(),
        servicePhone: phoneController.value.text,
        serviceImages: files,
      ),
      userResult.id.toString(),
    );
    result.fold((l) {
      Get.back();

      showError(context: context, message: l.message);
      if (l.errors.isNotEmpty) {
        l.errors.forEach((key, value) {
          Get.snackbar(
            "خطآ",
            value.first,
            snackPosition: SnackPosition.BOTTOM,
          );
        });
      }
    }, (r) {
      Get.back();
      if (r.data["success"]) {
        Get.offAll(() => const PostsPage());
      }

      print(r.data);
    });
  }
}
