import "dart:io";

import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/model/request/profile_request.dart";
import "package:cyarty/model/response/city.dart";
import "package:cyarty/model/response/governorate.dart";
import "package:cyarty/model/response/profile.dart";
import "package:cyarty/model/response/service_type_model.dart";
import "package:cyarty/repository/profile_repository.dart";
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

  final profile = UserProfile().obs;

  final serviceTypes = <ServiceTypeModel>[].obs;
  final governorates = <Governorate>[].obs;
  final city = <City>[].obs;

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

  final images = <ServiceImages>[].obs;
  @override
  void onInit() {
    super.onInit();
    UserResult userResult = users.get("user");

    fullNameController.value.text = userResult.name;
    phoneController.value.text =
        userResult.phone.substring(4, userResult.phone.length);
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

      profile.value = UserProfile.fromJson(r.data["data"]);
      if (UserProfile.fromJson(r.data["data"]).service != null) {
        serviceController.value.text =
            UserProfile.fromJson(r.data["data"]).service!.name!;

        activeServiceType.value =
            UserProfile.fromJson(r.data["data"]).service!.serviceTypeId!;

        setItem(UserProfile.fromJson(r.data["data"]).service!.id!);
        activeServiceGovernorate.value =
            UserProfile.fromJson(r.data["data"]).service!.governorateId!;

        city.value = governorates
            .where((p0) => p0.id == activeServiceGovernorate.value)
            .first
            .cities;

        activeServiceCity.value =
            UserProfile.fromJson(r.data["data"]).service!.cityId!;

        addressController.value.text =
            UserProfile.fromJson(r.data["data"]).service!.address ?? "";
        descController.value.text =
            UserProfile.fromJson(r.data["data"]).service!.description ?? "";
        for (var element
            in UserProfile.fromJson(r.data["data"]).service!.images!) {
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
        governorates.add(Governorate.fromMap(element));
      }
    });
  }

  void setServiceType(ServiceTypeModel? serviceType) {
    activeServiceType.value = serviceType!.id;
  }

  void setCity(Governorate? governorate) {
    city.clear();
    city.value = governorate!.cities;
    activeServiceGovernorate.value = governorate.id;
  }

  void setServiceCity(City? city) {
    activeServiceCity.value = city!.id;
  }

  void updateActive(BuildContext context, int index) {
    if (index == 2) {
      showError(context: context, message: "حدث خطأ");
    }
  }

  Future uploadImages(BuildContext context) async {
    try {
      List<XFile> images = await ImagePicker().pickMultiImage();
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
    String phone = phoneController.value.text;

    phone =
        phone.startsWith("0") ? phone.replaceFirst("0", "+964") : "+964$phone";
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