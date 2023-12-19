import "package:cyarty/common_lib.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/model/request/login_request.dart";
import "package:cyarty/model/request/new_password_request.dart";
import "package:cyarty/model/response/user.dart";
import "package:cyarty/phone_number.dart";
import "package:cyarty/repository/login_repository.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:cyarty/views/profile/profile_page.dart";
import "package:cyarty/views/reset/reset_password_page.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:cyarty/views/verify/reverify.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

class LoginController extends GetxController {
  final phoneResetController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  final otpResetController = TextEditingController().obs;
  final newPasswordController = TextEditingController().obs;

  final user = User().obs;

  final isLoading = false.obs;

  final tokenBox = Get.find<Box>(tag: tokenTag);

  final phone = "".obs;

  Future<void> verify({
    required String phone,
    required String password,
  }) async {
    final result = await loginRepository.login(
      LoginRequest(
        phone: PhoneNumber.toCountryIraq(phone),
        password: password,
      ),
    );

    result.fold((l) {
      l.errors.forEach((key, value) {
        if (value.first["error"] == "Verify your account") {
          Get.offAll(
            () => ReverifyPage(
              phone: phone,
            ),
          );
        }
        Get.snackbar(
          "خطآ",
          value.first["error"],
          snackPosition: SnackPosition.BOTTOM,
        );
      });
    }, (r) async {
      tokenBox.delete("register");
      tokenBox.delete("password");

      Box users = Get.find<Box>(tag: userTag);
      final userData = User.fromMap(r.data["data"]);
      user.value = userData;
      tokenBox.put(tokenTag, user.value.token);
      tokenBox.put(idTag, user.value.id);
      tokenBox.put(typeTag, user.value.type);
      if (userData.type == "vendor") {
        users.put(
          "user",
          UserResult(
            id: userData.id!,
            name: userData.name!,
            type: userData.type!,
            phone: userData.phone!,
            token: userData.token!,
            serviceType:
                userData.serviceType == null ? "" : userData.serviceType!.name,
            serviceID: userData.service?["id"],
          ),
        );
      } else {
        users.put(
          "user",
          UserResult(
            id: userData.id!,
            name: userData.name!,
            type: userData.type!,
            phone: userData.phone!,
            token: userData.token!,
            serviceType: "",
          ),
        );
      }

      if (user.value.type == "customer") {
        final value = await FirebaseMessaging.instance.getToken();
        await loginRepository.updateToken(value!);

        Get.offAll(() => const MainPage());
      } else if (user.value.service != null) {
        final value = await FirebaseMessaging.instance.getToken();
        await loginRepository.updateToken(value!);

        Get.offAll(() => const MainPage());
      } else {
        final value = await FirebaseMessaging.instance.getToken();
        await loginRepository.updateToken(value!);

        Get.offAll(() => const ProfilePage());
      }
    });
  }

  Future<void> resetPassword() async {
    Get.defaultDialog(
      title: "",
      content: const Center(child: CircularProgressIndicator()),
    );
    String phone = phoneResetController.value.text;

    phone =
        phone.startsWith("0") ? phone.replaceFirst("0", "+964") : "+964$phone";
    final result = await loginRepository.forgetPassword(phone);

    result.fold((l) {
      Get.back();
    }, (r) {
      Get.back();

      if (r.data["success"]) {
        Get.to(
          () => ResetPasswordPage(
            phone: phoneResetController.value.text,
            otp: "",
          ),
        );
      }
    });
  }

  Future<void> forgetPassword(BuildContext context, String phone) async {
    Get.defaultDialog(
      title: "",
      content: const Center(child: CircularProgressIndicator()),
    );
    final result = await loginRepository.resetPassword(
      ResetPasswordRequest(
        newPassword: newPasswordController.value.text,
        phone: "+964$phone",
        otp: otpResetController.value.text,
      ),
    );

    result.fold((l) {
      Get.back();

      showError(context: context, message: l.message);
    }, (r) {
      Get.back();

      if (r.data["success"]) {
        Get.offAll(() => const LoginPage());
      }
    });
  }

  @override
  void onClose() {
    super.onClose();

    phoneResetController.value.dispose();
    passwordController.value.dispose();
    otpResetController.value.dispose();
  }
}
