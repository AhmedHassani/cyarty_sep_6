import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:cyarty/views/forget/forget_password.dart';
import 'package:cyarty/views/register/register.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class LoginPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();

  FocusNode phoneNode = FocusNode();
  FocusNode passNode = FocusNode();
  LoginController controller = Get.put<LoginController>(LoginController());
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
                    const Text(
                      'SIGN IN',
                      style: TextStyle(fontSize: 44, color: Colors.white),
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
                    TextFormField(
                        focusNode: phoneNode,
                        controller: controller.phoneController.value,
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
                        obscureText: true,
                        controller: controller.passwordController.value,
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
                    GestureDetector(
                      onTap: () {
                        Get.to(() => RegisterPage());
                      },
                      child: const Text.rich(
                        TextSpan(
                          text: 'Don\'t have an account? ',
                          style: TextStyle(fontSize: 14, color: Colors.white),
                          children: <InlineSpan>[
                            TextSpan(
                              text: 'Register Now',
                              style: TextStyle(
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
                      child: const Text(
                        'Forget Password',
                        style: TextStyle(color: Colors.white),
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
                        child: const Text(
                          'LOGIN',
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
