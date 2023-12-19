import "package:cyarty/common_lib.dart";
import "package:cyarty/model/request/register_request.dart";
import "package:cyarty/model/request/verify_request.dart";
import "package:cyarty/repository/register_repository.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";
import "package:otp_text_field/otp_text_field.dart";

class RegisterController extends GetxController {
  final passwordController = TextEditingController().obs;
  final confirmPasswordController = TextEditingController().obs;
  final otpController = TextEditingController().obs;

  final registerResponse =
      const RegisterResponse(id: 1, otp: "", phone: "", email: "").obs;
  final otpFieldController = OtpFieldController().obs;
  final tokenBox = Get.find<Box>(tag: tokenTag);

  Future<bool> resendOtp(BuildContext context) async {
    Get.defaultDialog(
      title: "",
      content: const Center(child: CircularProgressIndicator()),
    );
    var response =
        await registerRepository.resendOtp(registerResponse.value.phone);

    print(registerResponse.value.phone);
    response.fold((l) {
      Get.back();

      if (l.errors.isNotEmpty) {
        l.errors.forEach((key, value) {
          Get.snackbar(
            "خطآ",
            value.first,
            snackPosition: SnackPosition.BOTTOM,
          );
        });
      }
      print(l.message);
    }, (r) {
      Get.back();
      showSuccess(
        context: context,
        message: "تم اعادة ارسال الرمز",
      );
    });
    return response.isRight();
  }

  Future<bool> verify(
    BuildContext context,
  ) async {
    if (otpController.value.text.length < 6) {
      showError(
        context: context,
        message: "يجب ان يتكون رمز التفعيل من ٦ احرف او ارقام",
      );

      return false;
    } else {
      Get.defaultDialog(
        title: "",
        content: const Center(child: CircularProgressIndicator()),
      );
      var response = await registerRepository.verify(
        VerifyRequest(
          otp: otpController.value.text,
          phone: registerResponse.value.phone,
        ),
      );
      response.fold((l) {
        Get.back();
        if (l.errors.isNotEmpty) {
          l.errors.forEach((key, value) {
            Get.snackbar(
              "خطآ",
              value.first,
              snackPosition: SnackPosition.BOTTOM,
            );
          });
        }
        print(l.message);
      }, (r) {
        Get.back();
      });
      return response.isRight();
    }
  }
}
