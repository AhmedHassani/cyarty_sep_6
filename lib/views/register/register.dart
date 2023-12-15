import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/user_type.dart';
import 'package:cyarty/controller/register_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../controller/settings_controller.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();

  UserType userType = UserType.customer;

  final fullNameNode = FocusNode();
  final phoneNode = FocusNode();
  final passNode = FocusNode();
  final confirmPasswordNode = FocusNode();
  final langController = Get.put(SettingsController());
  final registerController = Get.put(RegisterController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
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
                    const SizedBox.square(dimension: 20),
                    Text(
                      'SIGN UP'.tr,
                      style: const TextStyle(fontSize: 44, color: Colors.black),
                    ),
                    const SizedBox.square(dimension: 20),
                    TextFormField(
                      focusNode: fullNameNode,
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
                    const SizedBox.square(dimension: 20),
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
                              const SizedBox.square(dimension: 10),
                              // ignore: unrelated_type_equality_checks
                              langController.activeLang == 'ar'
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
                    const SizedBox.square(dimension: 20),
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
                    const SizedBox.square(dimension: 15),
                    TextFormField(
                        focusNode: confirmPasswordNode,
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
                          confirmPasswordNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          confirmPasswordNode.unfocus();
                        },
                        onSaved: (newValue) {
                          confirmPasswordNode.unfocus();
                        }),
                    const SizedBox.square(dimension: 15),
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
                              Obx(
                                () => Text(
                                  'Customer'.tr,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: registerController.userType.value ==
                                            UserType.customer
                                        ? primaryColor
                                        : Colors.grey,
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox.square(dimension: 15),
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
                                        color:
                                            registerController.userType.value ==
                                                    UserType.serviceprovider
                                                ? primaryColor
                                                : Colors.grey),
                                  ))
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox.square(dimension: 25),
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
