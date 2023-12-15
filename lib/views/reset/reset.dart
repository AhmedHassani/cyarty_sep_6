import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({
    super.key,
    required this.phone,
  });

  final String phone;

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final resetPasswordKey = GlobalKey<FormState>();

  final newPasswordNode = FocusNode();

  final otpNode = FocusNode();

  LoginController loginController = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            height: size.height * 0.8,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Form(
                key: resetPasswordKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BackButton(
                      color: Colors.white,
                    ),
                    const SizedBox.square(dimension: 15),
                    Text(
                      'FORGOT \nPASSWORD'.tr,
                      style: const TextStyle(fontSize: 44, color: Colors.black),
                    ),
                    const SizedBox.square(dimension: 35),
                    TextFormField(
                        focusNode: newPasswordNode,
                        controller: loginController.newPasswordController.value,
                        keyboardType: TextInputType.text,
                        validator: (String? value) {
                          if (value!.length < 6) {
                            return "password should be at least 6 digits".tr;
                          }
                          return null;
                        },
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: 'NEW PASSWORD'.tr,
                          hintStyle: const TextStyle(color: Colors.grey),
                          prefixIcon: const Icon(
                            Iconsax.mobile,
                            color: Colors.grey,
                            size: 24,
                          ),
                          filled: true, //<
                          fillColor: Colors.white,
                          focusColor: Colors.white,
                          border: outline,
                          enabledBorder: outline,
                          errorBorder: outline,
                          focusedBorder: outline,
                          disabledBorder: outline,
                        ),
                        onEditingComplete: () {
                          newPasswordNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          newPasswordNode.unfocus();
                        },
                        onSaved: (newValue) {
                          newPasswordNode.unfocus();
                        }),
                    const SizedBox.square(dimension: 35),
                    TextFormField(
                        focusNode: otpNode,
                        controller: loginController.otpResetController.value,
                        keyboardType: TextInputType.text,
                        validator: (String? value) {
                          if (value!.length < 6 || value.length > 6) {
                            return "otp should be 6 digits".tr;
                          }
                          return null;
                        },
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: 'OTP'.tr,
                          hintStyle: const TextStyle(color: Colors.grey),
                          prefixIcon: const Icon(
                            Iconsax.mobile,
                            color: Colors.grey,
                            size: 24,
                          ),
                          filled: true, //<
                          fillColor: Colors.white,
                          focusColor: Colors.white,
                          border: outline,
                          enabledBorder: outline,
                          errorBorder: outline,
                          focusedBorder: outline,
                          disabledBorder: outline,
                        ),
                        onEditingComplete: () {
                          newPasswordNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          newPasswordNode.unfocus();
                        },
                        onSaved: (newValue) {
                          newPasswordNode.unfocus();
                        }),
                    const Spacer(),
                    SizedBox(
                      width: size.width,
                      height: size.height * 0.05,
                      child: ElevatedButton(
                        style: btnStyle,
                        onPressed: () {
                          loginController.forgetPassword(widget.phone);
                        },
                        child: Text(
                          'VERIFY'.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
