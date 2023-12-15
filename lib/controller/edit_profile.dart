import 'dart:io';

import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/database/user.dart';
import 'package:cyarty/model/request/profile_request.dart';
import 'package:cyarty/model/response/city.dart';
import 'package:cyarty/model/response/governorate.dart';
import 'package:cyarty/model/response/profile.dart';
import 'package:cyarty/model/response/service_type.dart';
import 'package:cyarty/repository/profile_repository.dart';
import 'package:cyarty/views/posts/posts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileController extends GetxController {
  RxInt index = 0.obs;

  Rx<TextEditingController> fullNameController = TextEditingController().obs;
  Rx<TextEditingController> phoneController = TextEditingController().obs;

  InitializeController initializeController = Get.find<InitializeController>();
  FocusNode fullNameNode = FocusNode();

  Box users = Get.find<Box>(tag: userTag);

  Rx<UserProfile> profile = UserProfile().obs;

  RxList<ServiceType> serviceTypes = <ServiceType>[].obs;
  RxList<Governorate> governorates = <Governorate>[].obs;
  RxList<City> city = <City>[].obs;

  RxInt activeServiceType = 0.obs;
  RxInt activeServiceGovernorate = 0.obs;
  RxInt activeServiceCity = 0.obs;
  RxInt active = 0.obs;

  RxBool loading = true.obs;

  FocusNode service = FocusNode();
  Rx<TextEditingController> serviceController = TextEditingController().obs;
  FocusNode desc = FocusNode();
  Rx<TextEditingController> descController = TextEditingController().obs;
  FocusNode address = FocusNode();
  Rx<TextEditingController> addressController = TextEditingController().obs;

  RxList<File> files = <File>[].obs;

  RxList<ServiceImages> images = <ServiceImages>[].obs;
  @override
  void onInit() {
    super.onInit();
    UserResult userResult = users.get('user');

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

  setItem(int id) {
    print(serviceTypes);
  }

  getUserProfile() async {
    UserResult userResult = users.get('user');
    final results = await profileRepository.fetchUser(userResult.id);

    results.fold((l) {
      loading.value = false;
    }, (r) {
      loading.value = false;

      profile.value = UserProfile.fromJson(r.data['data']);
      if (UserProfile.fromJson(r.data['data']).service != null) {
        serviceController.value.text =
            UserProfile.fromJson(r.data['data']).service!.name!;

        activeServiceType.value =
            UserProfile.fromJson(r.data['data']).service!.serviceTypeId!;

        setItem(UserProfile.fromJson(r.data['data']).service!.id!);
        activeServiceGovernorate.value =
            UserProfile.fromJson(r.data['data']).service!.governorateId!;

        city.value = governorates
            .where((p0) => p0.id == activeServiceGovernorate.value)
            .first
            .cities;

        activeServiceCity.value =
            UserProfile.fromJson(r.data['data']).service!.cityId!;

        addressController.value.text =
            UserProfile.fromJson(r.data['data']).service!.address ?? '';
        descController.value.text =
            UserProfile.fromJson(r.data['data']).service!.description ?? '';
        for (var element
            in UserProfile.fromJson(r.data['data']).service!.images!) {
          images.add(element);
        }
      }
    });
  }

  Future fetchAllServiceTypes() async {
    final response = await profileRepository.fetchFields();
    response.fold((l) {}, (r) {
      final data = r.data;

      for (var element in data['data']) {
        serviceTypes.add(ServiceType.fromMap(element));
      }
    });
  }

  Future fetchAllGovernorateList() async {
    final response = await profileRepository.fetchGovernorates();
    response.fold((l) {}, (r) {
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
    activeServiceGovernorate.value = governorate.id;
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
      XFile? image = await ImagePicker().pickImage(source: ImageSource.camera);
      if (files.length < 4) {
        files.add(File(image!.path));
      } else {
        showError(context: context, message: 'لا يمكنك اختيار اكثر من 4 صور');
      }
      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  List<File> selectedFiles(List<XFile> images) {
    for (var element in images) {
      if (files.length < 4) {
        files.add(File(element.path));
      } else {
        showError(context: context, message: 'لا يمكنك اختيار اكثر من 4 صور');
      }
    }
    return files;
  }

  updateProfile() async {
    if (fullNameController.value.text.length < 5) {
      showError(context: context, message: 'يرجى ادخال الاسم بصورة كاملة');
    } else if (phoneController.value.text.length < 10) {
      showError(context: context, message: 'يرجى التئكد من صحة رقم الهاتف ');
    } else if (activeServiceType.value == 0) {
      showError(context: context, message: 'يرجى اختيار نوع الخدمة');
    } else if (serviceController.value.text.length < 5) {
      showError(context: context, message: 'يرجى التئكد من صحة اسم الخدمة');
    } else if (activeServiceGovernorate.value == 0) {
      showError(context: context, message: 'يرجى اختيار المحافظة');
    } else if (activeServiceCity.value == 0) {
      showError(context: context, message: 'يرجى اختيار المدينة ');
    } else if (index.value == 0) {
      index.value++;
    }
  }

  updateCustomerProfileData() {}

  removeImage(int id, int index) async {
    final result = await profileRepository.deleteServiceImage(id);

    result.fold((l) {}, (r) {
      images.removeAt(index);

      Get.back();
      showSuccess(context: context, message: 'تم حذف الصورة بنجاح!');
    });
  }

  updateProfileData() async {
    UserResult userResult = users.get('user');
    Get.defaultDialog(
      title: '',
      content: const Center(child: CircularProgressIndicator()),
    );
    String phone = phoneController.value.text;

    phone =
        phone.startsWith('0') ? phone.replaceFirst('0', '+964') : '+964$phone';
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
            serviceImages: files),
        userResult.id.toString());
    result.fold((l) {
      Get.back();
      print(l.message);
    }, (r) {
      Get.back();
      if (r.data['success']) {
        Get.offAll(() => const PostsPage());
      }

      print(r.data);
    });
  }
}

// 964