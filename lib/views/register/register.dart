import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/user_type.dart';
import 'package:cyarty/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../controller/settings_controller.dart';

class RegisterPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  UserType userType = UserType.customer;

  FocusNode fullnameNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode passNode = FocusNode();
  FocusNode confirmpassNode = FocusNode();
  SettingsController langController = Get.put(SettingsController());
  RegisterController registerController =
      Get.put<RegisterController>(RegisterController());

  RegisterPage({super.key});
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
                    const BackButton(
                      color: Colors.white,
                    ),
                    const Gap(20),
                    Text(
                      'SIGN UP'.tr,
                      style: const TextStyle(fontSize: 44, color: Colors.black),
                    ),
                    const Gap(20),
                    TextFormField(
                      focusNode: fullnameNode,
                      controller: registerController.fullNameController.value,
                      keyboardType: TextInputType.text,
                      validator: (String? value) {
                        if (value!.isEmpty) {
                          return "full name should not be empty".tr;
                        }
                        return null;
                      },
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                      decoration: InputDecoration(
                        hintText: 'FULLNAME'.tr,
                        hintStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: const Icon(
                          Iconsax.user,
                          color: Colors.grey,
                          size: 24,
                        ),
                        border: outline,
                        filled: true, //<
                        fillColor: Colors.white,
                        enabledBorder: outline,
                        errorBorder: outline,
                        focusedBorder: outline,
                        disabledBorder: outline,
                      ),
                    ),
                    const Gap(20),
                    TextFormField(
                      controller: registerController.phoneController.value,
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                      decoration: InputDecoration(
                        hintText: 'PHONE NUMBER'.tr,
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/images/iraq.png',
                                width: 30,
                              ),
                              const Gap(10),
                              // ignore: unrelated_type_equality_checks
                              langController.active_lang == 'ar'
                                  ? const Text(
                                      '964+',
                                    )
                                  : const Text('+964'),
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
                    const Gap(20),
                    // IntlPhoneField(
                    //   controller: registerController.phoneController.value,
                    //   decoration: InputDecoration(
                    //     hintText: 'PHONE NUMBER',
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
                    //   onCountryChanged: (country) {},
                    // ),
                    TextFormField(
                        focusNode: passNode,
                        obscureText: true,
                        controller: registerController.passwordController.value,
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
                    TextFormField(
                        focusNode: confirmpassNode,
                        obscureText: true,
                        controller:
                            registerController.confirmpasswordController.value,
                        validator: (String? value) {
                          if (value! !=
                              registerController
                                  .passwordController.value.text) {
                            return "Password must be same as above".tr;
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
                          hintText: 'Confirm PASSWORD'.tr,
                          hintStyle: const TextStyle(color: Colors.grey),
                          border: outline,
                          enabledBorder: outline,
                          errorBorder: outline,
                          focusedBorder: outline,
                          disabledBorder: outline,
                        ),
                        onEditingComplete: () {
                          confirmpassNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          confirmpassNode.unfocus();
                        },
                        onSaved: (newValue) {
                          confirmpassNode.unfocus();
                        }),
                    const Gap(15),
                    Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Obx(() {
                                print(registerController.userType.value);
                                return Radio(
                                  activeColor: const Color(0xff004ABC),
                                  value: UserType.customer,
                                  groupValue: registerController.userType.value,
                                  onChanged: (UserType? value) {
                                    registerController.userType.value = value!;
                                  },
                                );
                              }),
                              Obx(() => Text(
                                    'Customer'.tr,
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: registerController.userType ==
                                                UserType.customer
                                            ? primaryColor
                                            : Colors.grey),
                                  ))
                            ],
                          ),
                          const Gap(15),
                          Row(
                            children: [
                              Obx(() {
                                print(registerController.userType.value);
                                return Radio(
                                  activeColor: const Color(0xff004ABC),
                                  value: UserType.serviceprovider,
                                  groupValue: registerController.userType.value,
                                  onChanged: (UserType? value) {
                                    registerController.userType.value = value!;
                                  },
                                );
                              }),
                              Obx(() => Text(
                                    'Service provider'.tr,
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: registerController.userType ==
                                                UserType.serviceprovider
                                            ? primaryColor
                                            : Colors.grey),
                                  ))
                            ],
                          ),
                        ],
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
                            registerController.register();
                          }
                        },
                        child: Text(
                          'Sign Up'.tr,
                          style: const TextStyle(
                              fontSize: 16, color: Colors.white),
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
