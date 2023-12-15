import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/config/user_type.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/model/request/register_request.dart';
import 'package:cyarty/model/request/verify_request.dart';
import 'package:cyarty/model/response/register_response.dart';
import 'package:cyarty/repository/register_repository.dart';
import 'package:cyarty/views/verify/verify.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:otp_text_field/otp_text_field.dart';

class RegisterController extends GetxController {
  Rx<UserType> userType = UserType.customer.obs;
  Rx<TextEditingController> fullNameController = TextEditingController().obs;
  Rx<TextEditingController> phoneController = TextEditingController().obs;
  Rx<TextEditingController> passwordController = TextEditingController().obs;
  Rx<TextEditingController> confirmpasswordController =
      TextEditingController().obs;
  Rx<TextEditingController> otpController = TextEditingController().obs;

  Rx<RegisterResponse> registerResponse =
      RegisterResponse(name: '', otp: '', phone: '').obs;
  Rx<OtpFieldController> otpFieldController = OtpFieldController().obs;
  Box tokenBox = Get.find<Box>(tag: tokenTag);
  register() async {
    EasyLoading.show();

    String phone = phoneController.value.text;

    phone =
        phone.startsWith('0') ? phone.replaceFirst('0', '+964') : '+964$phone';
    var response = await registerRepository.register(
      RegisterRequest(
        name: fullNameController.value.text,
        phone: phone,
        password: passwordController.value.text,
        cPassword: passwordController.value.text,
        userType: userType.value == UserType.customer ? "customer" : "vendor",
      ),
    );
    response.fold((l) {
      EasyLoading.dismiss();
      if (l.errors.isNotEmpty) {
        l.errors.forEach((key, value) {
          Get.snackbar(
            'خطآ',
            value.first,
            snackPosition: SnackPosition.BOTTOM,
          );
        });
      }
      print(l.message);
    }, (r) async {
      EasyLoading.dismiss();
      print(r.data);
      var data = r.data;
      registerResponse.value = RegisterResponse.fromMap(data['data']);

      tokenBox.put('register', true);
      tokenBox.put('phone', phoneController.value.text);
      tokenBox.put('password', passwordController.value.text);
      await Network.initializeInterceptors().then((value) async {
        Get.offAll(
          () => const VerifyPage(),
        );
      });
    });
  }

  Future<bool> resendOtp() async {
    Get.defaultDialog(
      title: '',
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
            'خطآ',
            value.first,
            snackPosition: SnackPosition.BOTTOM,
          );
        });
      }
      print(l.message);
    }, (r) {
      Get.back();
      showSuccess(context: context, message: 'تم اعادة ارسال الرمز');
    });
    return response.isRight();
  }

  Future<bool> verify() async {
    if (otpController.value.text.length < 6) {
      showError(
          context: context,
          message: 'يجب ان يتكون رمز التفعيل من ٦ احرف او ارقام');

      return false;
    } else {
      Get.defaultDialog(
        title: '',
        content: const Center(child: CircularProgressIndicator()),
      );
      var response = await registerRepository.verify(
        VerifyRequest(
            otp: otpController.value.text, phone: registerResponse.value.phone),
      );
      response.fold((l) {
        Get.back();
        if (l.errors.isNotEmpty) {
          l.errors.forEach((key, value) {
            Get.snackbar(
              'خطآ',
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
