import "package:cyarty/config/constant.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/model/response/logged_user.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";

class AuthController extends GetxController {
  final tokenBox = Get.find<Box>(tag: tokenTag);
  final initializeController = Get.find<InitializeController>();

  Future<void> logout() async {
    await tokenBox.put(typeTag, null);
    await tokenBox.put(idTag, null);
    await tokenBox.put(tokenTag, null);
    await tokenBox.delete(typeTag);
    await tokenBox.delete(idTag);
    await tokenBox.delete(tokenTag);
    initializeController.user.value = const LoggedUser(
      id: 1,
      name: "name",
      email: null,
      phone: "phone",
      userType: UserType.customer,
      imagePath: null,
      service: null,
    );
    await Get.offAll(() => const LoginPage());
  }
}
