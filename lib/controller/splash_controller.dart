import "package:cyarty/config/constant.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/controller/auth_controller.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/model/response/profile_model.dart";
import "package:cyarty/repository/profile_repository.dart";
import "package:cyarty/views/profile/profile_page.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";

class SplashController extends GetxController {
  final users = Get.find<Box>(tag: userTag);

  final profile = fakeProfile.obs;
  final loading = true.obs;

  @override
  void onInit() {
    getUserProfile();
    super.onInit();
  }

  Future<void> getUserProfile() async {
    UserResult userResult = users.get("user");
    final results = await profileRepository.fetchUser(userResult.id);

    results.fold((l) {
      AuthController authController = AuthController();
      authController.logout();
      loading.value = false;
    }, (r) {
      loading.value = false;

      profile.value = ProfileModel.fromJson(r.data["data"]);

      if (profile.value.type == UserType.vendor) {
        if (profile.value.service == null) {
          Get.offAll(() => const ProfilePage());
        } else {
          Get.offAll(() => const MainPage());
        }
      } else {
        Get.offAll(() => const MainPage());
      }
    });
  }
}
