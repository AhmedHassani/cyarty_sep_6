import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/user_type.dart';
import 'package:cyarty/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class RegisterPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  UserType userType = UserType.customer;

  FocusNode fullnameNode = FocusNode();
  FocusNode phoneNode = FocusNode();
  FocusNode passNode = FocusNode();
  FocusNode confirmpassNode = FocusNode();
  RegisterController registerController =
      Get.put<RegisterController>(RegisterController());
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
                    const Text(
                      'SIGN UP',
                      style: TextStyle(fontSize: 44, color: Colors.white),
                    ),
                    const Gap(20),
                    TextFormField(
                        focusNode: fullnameNode,
                        controller: registerController.fullNameController.value,
                        keyboardType: TextInputType.text,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return "full name should not be empty";
                          }
                          return null;
                        },
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: 'FULLNAME',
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
                        onEditingComplete: () {
                          phoneNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          phoneNode.unfocus();
                        },
                        onSaved: (newValue) {
                          phoneNode.unfocus();
                        }),
                    const Gap(25),
                    TextFormField(
                        focusNode: phoneNode,
                        controller: registerController.phoneController.value,
                        keyboardType: TextInputType.phone,
                        validator: (String? value) {
                          if (value!.length < 11) {
                            return "phone number should be at least 11 number";
                          }
                          return null;
                        },
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                        decoration: InputDecoration(
                          hintText: 'PHONE NUMBER',
                          hintStyle: const TextStyle(color: Colors.grey),
                          filled: true, //<
                          fillColor: Colors.white,
                          prefixIcon: const Icon(
                            Iconsax.mobile,
                            color: Colors.grey,
                            size: 24,
                          ),
                          border: outline,
                          enabledBorder: outline,
                          errorBorder: outline,
                          focusedBorder: outline,
                          disabledBorder: outline,
                        ),
                        onEditingComplete: () {
                          phoneNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          phoneNode.unfocus();
                        },
                        onSaved: (newValue) {
                          phoneNode.unfocus();
                        }),
                    const Gap(25),
                    TextFormField(
                        focusNode: passNode,
                        obscureText: true,
                        controller: registerController.passwordController.value,
                        validator: (String? value) {
                          if (value!.length < 6) {
                            return "password should be at least 6 character";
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
                          hintText: 'PASSWORD',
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
                            return "Password must be same as above";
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
                          hintText: 'Confirm PASSWORD',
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
                    Row(
                      children: [
                        Row(
                          children: [
                            Obx(() {
                              print(registerController.userType.value);
                              return Radio(
                                activeColor: Color(0xff004ABC),
                                value: UserType.customer,
                                groupValue: registerController.userType.value,
                                onChanged: (UserType? value) {
                                  registerController.userType.value = value!;
                                },
                              );
                            }),
                            const Text(
                              'Customer',
                              style:
                                  TextStyle(fontSize: 14, color: Colors.white),
                            )
                          ],
                        ),
                        const Gap(15),
                        Row(
                          children: [
                            Obx(() {
                              print(registerController.userType.value);
                              return Radio(
                                activeColor: Color(0xff004ABC),
                                value: UserType.serviceprovider,
                                groupValue: registerController.userType.value,
                                onChanged: (UserType? value) {
                                  registerController.userType.value = value!;
                                },
                              );
                            }),
                            const Text(
                              'Service provider',
                              style:
                                  TextStyle(fontSize: 14, color: Colors.grey),
                            )
                          ],
                        ),
                      ],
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
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(fontSize: 16, color: Colors.black),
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
