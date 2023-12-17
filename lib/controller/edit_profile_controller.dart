import "dart:io";

import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/model/request/profile_request.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:cyarty/model/response/profile_model.dart";
import "package:cyarty/model/response/service_type_model.dart";
import "package:cyarty/repository/profile_repository.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/posts/posts_page.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";
import "package:image_picker/image_picker.dart";

class EditProfileController extends GetxController {
  final index = 0.obs;

  final fullNameController = TextEditingController().obs;
  final phoneController = TextEditingController().obs;
  final initializeController = Get.find<InitializeController>();
  final fullNameNode = FocusNode();

  final users = Get.find<Box>(tag: userTag);

  final profile = fakeProfile.obs;

  final serviceTypes = <ServiceTypeModel>[].obs;
  final governorates = <GovernorateDetailsModel>[].obs;
  final city = <GovernorateDetailsCityModel>[].obs;

  final activeServiceType = 0.obs;
  final activeServiceGovernorate = 0.obs;
  final activeServiceCity = 0.obs;
  final active = 0.obs;

  final loading = true.obs;

  final service = FocusNode();
  final serviceController = TextEditingController().obs;
  final desc = FocusNode();
  final descController = TextEditingController().obs;
  final address = FocusNode();
  final addressController = TextEditingController().obs;

  final files = <File>[].obs;

  final images = <ProfileServiceImagesModel>[].obs;
  @override
  void onInit() {
    super.onInit();

    fetchAllServiceTypes().then((value) {
      fetchAllGovernorateList().then((value) {
        getUserProfile();
      });
    });

    ever(activeServiceType, setItem);
  }

  void setItem(int id) {
    print(serviceTypes);
  }

  Future<void> getUserProfile() async {
    UserResult userResult = users.get("user");
    final results = await profileRepository.fetchUser(userResult.id);

    results.fold((l) {
      loading.value = false;
    }, (r) {
      loading.value = false;

      profile.value = ProfileModel.fromJson(r.data["data"]);
      if (ProfileModel.fromJson(r.data["data"]).service != null) {
        serviceController.value.text =
            ProfileModel.fromJson(r.data["data"]).service!.name!;

        activeServiceType.value =
            ProfileModel.fromJson(r.data["data"]).service!.serviceTypeId!;

        setItem(ProfileModel.fromJson(r.data["data"]).service!.id);
        activeServiceGovernorate.value =
            ProfileModel.fromJson(r.data["data"]).service!.governorateId!;

        city.value = governorates
            .where((p0) => p0.id == activeServiceGovernorate.value)
            .first
            .cities;

        activeServiceCity.value =
            ProfileModel.fromJson(r.data["data"]).service!.cityId!;

        addressController.value.text =
            ProfileModel.fromJson(r.data["data"]).service!.address ?? "";
        descController.value.text =
            ProfileModel.fromJson(r.data["data"]).service!.description ?? "";
        for (var element
            in ProfileModel.fromJson(r.data["data"]).service!.images!) {
          images.add(element);
        }
      }
    });
  }

  Future fetchAllServiceTypes() async {
    final response = await profileRepository.fetchFields();
    response.fold((l) {}, (r) {
      final data = r.data;

      for (var element in data["data"]) {
        serviceTypes.add(ServiceTypeModel.fromJson(element));
      }
    });
  }

  Future fetchAllGovernorateList() async {
    final response = await profileRepository.fetchGovernorates();
    response.fold((l) {}, (r) {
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

  void updateActive(BuildContext context, int index) {
    if (index == 2) {
      showError(context: context, message: "حدث خطأ");
    }
  }

  Future uploadImages(BuildContext context) async {
    try {
      final images = await ImagePicker().pickMultiImage();
      selectedFiles(context, images);
      Get.back();
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
    }
  }

  Future uploadImages2(BuildContext context) async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.camera);
      if (files.length < 4) {
        files.add(File(image!.path));
      } else {
        showError(context: context, message: "لا يمكنك اختيار اكثر من 4 صور");
      }
      Get.back();
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
    }
  }

  List<File> selectedFiles(BuildContext context, List<XFile> images) {
    for (var element in images) {
      if (files.length < 4) {
        files.add(File(element.path));
      } else {
        showError(context: context, message: "لا يمكنك اختيار اكثر من 4 صور");
      }
    }
    return files;
  }

  Future<void> updateProfile(BuildContext context) async {
    if (fullNameController.value.text.length < 5) {
      showError(
        context: context,
        message: context.l10n.pleaseEnterYourFullName,
      );
    } else if (phoneController.value.text.length < 10) {
      showError(
        context: context,
        message: context.l10n.pleaseMakeSureThePhoneNumberIsCorrect,
      );
    } else if (activeServiceType.value == 0) {
      showError(
        context: context,
        message: context.l10n.pleaseSelectTheServiceType,
      );
    } else if (serviceController.value.text.length < 5) {
      showError(
        context: context,
        message: context.l10n.pleaseMakeSureThatTheServiceNameIsCorrect,
      );
    } else if (activeServiceGovernorate.value == 0) {
      showError(
        context: context,
        message: context.l10n.pleaseSelectAGovernorate,
      );
    } else if (activeServiceCity.value == 0) {
      showError(
        context: context,
        message: context.l10n.pleaseSelectACity,
      );
    } else if (index.value == 0) {
      index.value++;
    }
  }

  Future<void> removeImage(BuildContext context, int id, int index) async {
    final result = await profileRepository.deleteServiceImage(id);

    result.fold((l) {}, (r) {
      images.removeAt(index);

      Get.back();
      showSuccess(context: context, message: "تم حذف الصورة بنجاح!");
    });
  }

  Future<void> updateProfileData() async {
    UserResult userResult = users.get("user");
    Get.defaultDialog(
      title: "",
      content: const Center(child: CircularProgressIndicator()),
    );
    final phone = toIraqCountryPhoneNumber(phoneController.value.text);
    print(phone);
    final result = await profileRepository.updateProfile(
      ProfileRequest(
        name: fullNameController.value.text,
        serviceName: serviceController.value.text,
        serviceGovernorateID: activeServiceGovernorate.value.toString(),
        serviceCityID: activeServiceCity.value.toString(),
        serviceAddress: addressController.value.text,
        serviceDescription: descController.value.text,
        serviceTypeID: activeServiceType.value.toString(),
        servicePhone: phone,
        serviceImages: files,
      ),
      userResult.id.toString(),
    );
    result.fold((l) {
      Get.back();
      print(l.message);
    }, (r) {
      Get.back();
      if (r.data["success"]) {
        Get.offAll(() => const PostsPage());
      }

      print(r.data);
    });
  }

  void updateCustomerProfileData() {}
}

// 964