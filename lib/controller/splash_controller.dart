import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/database/user.dart';
import 'package:cyarty/repository/profile_repository.dart';
import 'package:cyarty/views/profile/profile.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:get/get.dart';
import 'package:cyarty/model/response/profile.dart' as Profile;
import 'package:hive_flutter/hive_flutter.dart';

class SplashController extends GetxController {
  Box users = Get.find<Box>(tag: userPrefKey);

  Rx<Profile.Profile> profile = Profile.Profile().obs;
  RxBool loading = true.obs;

  @override
  void onInit() {
    getUserProfile();
    super.onInit();
  }

  getUserProfile() async {
    UserResult userResult = users.get('user');
    final results = await profileRepository.fetchUser(userResult.id);

    results.fold((l) {
      AuthController authController = AuthController();
      authController.logout();
      loading.value = false;
    }, (r) {
      loading.value = false;

      profile.value = Profile.Profile.fromJson(r.data['data']);

      if (profile.value.type == "vendor") {
        if (profile.value.service == null) {
          Get.offAll(() => ProfilePage());
        } else {
          Get.offAll(() => const TapsPage());
        }
      } else {
        Get.offAll(() => const TapsPage());
      }
    });
  }
}
