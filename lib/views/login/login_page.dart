import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/login_controller.dart";
import "package:cyarty/views/forget/forget_password.dart";
import "package:cyarty/views/register/register.dart";
import "package:flutter/material.dart";

import "package:get/get.dart";
import "package:iconsax/iconsax.dart";

import "../../controller/settings_controller.dart";

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  FocusNode phoneNode = FocusNode();

  FocusNode passNode = FocusNode();

  LoginController controller = Get.put<LoginController>(LoginController());

  SettingsController langController = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            child: Padding(
              padding: const EdgeInsets.only(top: 14, bottom: 14),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 14, left: 14),
                      child: Text(
                        "SIGN IN".tr,
                        style:
                            const TextStyle(fontSize: 44, color: primaryColor),
                      ),
                    ),
                    const SizedBox.square(dimension: 70),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Spacer(),
                        // ignore: unrelated_type_equality_checks
                        langController.activeLang == "ar"
                            ? Image.asset(
                                "assets/images/editnew2.jpg",
                                height: size.height * 0.22,
                              )
                            : Image.asset(
                                "assets/images/editnew.png",
                                height: size.height * 0.22,
                              ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.only(right: 14, left: 14),
                      child: TextFormField(
                        controller: controller.phoneController.value,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: "PHONE NUMBER".tr,
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  "assets/images/iraq.png",
                                  width: 30,
                                ),
                                const SizedBox.square(dimension: 10),
                                // ignore: unrelated_type_equality_checks
                                langController.activeLang == "ar"
                                    ? const Text(
                                        "964+",
                                      )
                                    : const Text("+964"),
                              ],
                            ),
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
                        onChanged: (value) {},
                        validator: (p0) {
                          if (p0!.length < 10) {
                            return "phone number should be at least 10 number"
                                .tr;
                          }
                          return null;
                        },
                      ),
                    ),
                    // IntlPhoneField(
                    //   //countries: const ['IQ'],
                    //   controller: controller.phoneController.value,
                    //   decoration: InputDecoration(
                    //     hintText: 'PHONE NUMBER'.tr,
                    //     hintStyle: const TextStyle(color: Colors.grey),
                    //     prefixIcon: const Icon(
                    //       Iconsax.mobile,
                    //       color: Colors.grey,
                    //       size: 24,
                    //     ),

                    //     filled: true, //<
                    //     fillColor: Colors.white,
                    //     focusColor: Colors.white,
                    //     border: outline,
                    //     enabledBorder: outline,
                    //     errorBorder: outline,
                    //     focusedBorder: outline,
                    //     disabledBorder: outline,
                    //   ),
                    //   validator: (p0) {
                    //     if (p0!.number.length < 10) {
                    //       return "phone number should be at least 10 number".tr;
                    //     }
                    //     return null;
                    //   },
                    //   initialCountryCode: 'IQ',

                    //   onChanged: (phone) {
                    //     print(phone.completeNumber);
                    //   },
                    //   onCountryChanged: (country) {
                    //     print(
                    //         '===========Country changed to: ${country.dialCode}');
                    //   },
                    // ),
                    const SizedBox.square(dimension: 15),
                    Padding(
                      padding: const EdgeInsets.only(right: 14, left: 14),
                      child: TextFormField(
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
                            hintText: "PASSWORD".tr,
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
                          },),
                    ),
                    const SizedBox.square(dimension: 15),
                    Padding(
                      padding: const EdgeInsets.only(right: 14, left: 14),
                      child: GestureDetector(
                        onTap: () {
                          Get.to(() => const RegisterPage());
                        },
                        child: Text.rich(
                          TextSpan(
                            text: "Don't have an account?".tr,
                            style: const TextStyle(
                                fontSize: 14, color: primaryColor,),
                            children: <InlineSpan>[
                              TextSpan(
                                text: "Register Now".tr,
                                style: const TextStyle(
                                    fontSize: 14, color: secondaryColor,),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox.square(dimension: 5),
                    Padding(
                      padding: const EdgeInsets.only(right: 14, left: 14),
                      child: GestureDetector(
                        onTap: () {
                          Get.to(() => const ForgetPassword());
                        },
                        child: Text(
                          "Forget Password".tr,
                          style: const TextStyle(color: secondaryColor),
                        ),
                      ),
                    ),
                    const SizedBox.square(dimension: 25),
                    Padding(
                      padding: const EdgeInsets.only(right: 14, left: 14),
                      child: SizedBox(
                        width: size.width,
                        height: size.height * 0.055,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),),
                            backgroundColor: primaryColor,
                          ),
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              controller.login();
                            }
                          },
                          child: Text(
                            "LOGIN".tr,
                            style: const TextStyle(
                                fontSize: 16, color: Colors.white,),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox.square(dimension: 15),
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
