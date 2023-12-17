import "package:cyarty/config/constant.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/model/response/logged_user.dart";
import "package:cyarty/repository/profile_repository.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

class InitializeController extends GetxController {
  final tokenBox = Get.find<Box>(tag: tokenTag);
  final user = const LoggedUser(
    id: 1,
    name: "name",
    email: null,
    phone: "phone",
    userType: UserType.customer,
    imagePath: null,
    service: null,
  ).obs;
  @override
  void onInit() {
    print(user.value);

    super.onInit();
  }

  Future<void> fetchUserProfile() async {
    int id = tokenBox.get(idTag, defaultValue: 0) ?? 0;
    String token = tokenBox.get(tokenTag, defaultValue: "") ?? "";
    if (token != "") {
      if (id != 0) {
        final result = await profileRepository.fetchUser(id);

        result.fold((l) {
          print(l);
        }, (r) {
          print(r);
          user.value = LoggedUser.fromJson(r.data["data"]);
        });
      }
    }
  }

  void setUser(LoggedUser myUser) {
    user.value = myUser;
  }

  Future<void> fetchUserProfileById(int id) async {
    String token = tokenBox.get(tokenTag, defaultValue: "") ?? "";
    if (token != "") {
      if (id != 0) {
        final result = await profileRepository.fetchUser(id);

        result.fold((l) {
          print(l);
        }, (r) {
          print(r);
          user.value = LoggedUser.fromJson(r.data["data"]);
        });
      }
    }
  }
}
