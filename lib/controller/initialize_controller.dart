import 'package:cyarty/config/constant.dart';
import 'package:cyarty/model/response/logged_user.dart';
import 'package:cyarty/repository/profile_repository.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class InitializeController extends GetxController {
  Box tokenBox = Get.find<Box>(tag: TOKEN);
  Rx<LoggedUser> user = LoggedUser().obs;
  @override
  void onInit() {
    fetchUserProfile();
    super.onInit();
  }

  fetchUserProfile() async {
    int id = tokenBox.get(ID, defaultValue: 0);
    if (id != 0) {
      final result = await profileRepository.fetchUser(id);

      result.fold((l) {
        print(l);
      }, (r) {
        print(r);
        user.value = LoggedUser.fromMap(r.data['data']);
      });
    }
  }
}
