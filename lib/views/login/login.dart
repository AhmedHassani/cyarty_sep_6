import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:cyarty/views/forget/forget_password.dart';
import 'package:cyarty/views/register/register.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class LoginPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();

  FocusNode phoneNode = FocusNode();
  FocusNode passNode = FocusNode();
  LoginController controller = Get.put<LoginController>(LoginController());

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SIGN IN'.tr,
                      style: const TextStyle(fontSize: 44, color: Colors.white),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Spacer(),
                        Image.asset(
                          'assets/images/spare-parts.png',
                          height: size.height * 0.4,
                        )
                      ],
                    ),
                    IntlPhoneField(
                      controller: controller.phoneController.value,
                      decoration: InputDecoration(
                        hintText: 'PHONE NUMBER'.tr,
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
                      validator: (p0) {
                        if (p0!.number.length < 10) {
                          return "phone number should be at least 10 number".tr;
                        }
                        return null;
                      },
                      initialCountryCode: 'IQ',
                      onChanged: (phone) {
                        print(phone.completeNumber);
                      },
                      onCountryChanged: (country) {
                        print('Country changed to: ${country.name}');
                      },
                    ),
                    TextFormField(
                        obscureText: true,
                        controller: controller.passwordController.value,
                        validator: (String? value) {
                          if (value!.length < 6) {
                            return "password should be at least 6 digits".tr;
                          }
                          return null;
                        },
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Iconsax.password_check,
                            color: Colors.grey,
                            size: 24,
                          ),
                          filled: true, //<
                          fillColor: Colors.white,
                          hintText: 'PASSWORD'.tr,
                          hintStyle: const TextStyle(color: Colors.grey),
                          border: outline,
                          enabledBorder: outline,
                          errorBorder: outline,
                          focusedBorder: outline,
                          disabledBorder: outline,
                        ),
                        onEditingComplete: () {
                          passNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          passNode.unfocus();
                        },
                        onSaved: (newValue) {
                          passNode.unfocus();
                        }),
                    const Gap(15),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => RegisterPage());
                      },
                      child: Text.rich(
                        TextSpan(
                          text: 'Don\'t have an account?'.tr,
                          style: const TextStyle(
                              fontSize: 14, color: Colors.white),
                          children: <InlineSpan>[
                            TextSpan(
                              text: 'Register Now'.tr,
                              style: const TextStyle(
                                  fontSize: 14, color: secondaryColor),
                            )
                          ],
                        ),
                      ),
                    ),
                    const Gap(5),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => ForgetPassword());
                      },
                      child: Text(
                        'Forget Password'.tr,
                        style: const TextStyle(color: secondaryColor),
                      ),
                    ),
                    const Gap(25),
                    SizedBox(
                      width: size.width,
                      height: size.height * 0.055,
                      child: ElevatedButton(
                        style: btnStyle,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            controller.login();
                          }
                        },
                        child: Text(
                          'LOGIN'.tr,
                          style: const TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      ),
                    ),
                    const Gap(15),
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
