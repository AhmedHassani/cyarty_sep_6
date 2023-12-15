import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/login_controller.dart";
import "package:flutter/material.dart";

import "package:get/get.dart";

import "../../controller/settings_controller.dart";

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final myKey = GlobalKey<FormState>();

  FocusNode phoneNode = FocusNode();

  LoginController loginController = Get.find<LoginController>();

  SettingsController langController = Get.put(SettingsController());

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
                key: myKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BackButton(
                      color: Colors.white,
                    ),
                    const SizedBox.square(dimension: 15),
                    Text(
                      "FORGOT \nPASSWORD".tr,
                      style: const TextStyle(fontSize: 44, color: Colors.black),
                    ),
                    const SizedBox.square(dimension: 35),
                    TextFormField(
                      controller: loginController.phoneResetController.value,
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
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
                          return "phone number should be at least 10 number".tr;
                        }
                        return null;
                      },
                    ),
                    // IntlPhoneField(
                    //   controller: loginController.phoneResetController.value,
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
                    // validator: (p0) {
                    //   if (p0!.number.length < 10) {
                    //     return "phone number should be at least 10 number".tr;
                    //   }
                    //     return null;
                    //   },
                    //   initialCountryCode: 'IQ',
                    //   onChanged: (phone) {
                    //     print(phone.completeNumber);
                    //   },
                    //   onCountryChanged: (country) {
                    //     print('Country changed to: ${country.name}');
                    //   },
                    // ),
                    const Spacer(),
                    SizedBox(
                      width: size.width,
                      height: size.height * 0.05,
                      child: ElevatedButton(
                        style: buttonStyle,
                        onPressed: () {
                          if (myKey.currentState!.validate()) {
                            loginController.resetPassword();
                          }
                        },
                        child: Text(
                          "Verify".tr,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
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
