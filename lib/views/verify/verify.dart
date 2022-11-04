import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class VerifyPage extends StatelessWidget {
  RegisterController registerController =
      Get.put<RegisterController>(RegisterController());
  FocusNode focusNode = FocusNode();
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BackButton(
                    color: Colors.white,
                  ),
                  Gap(15),
                  Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 32, color: Colors.white),
                  ),
                  const Gap(50),
                  Center(
                    child: Text(
                      'We have sent a 4 digit OTP to your phone',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                  const Gap(15),
                  TextFormField(
                      focusNode: focusNode,
                      controller: registerController.passwordController.value,
                      validator: (String? value) {
                        if (value!.length < 6) {
                          return "password should be at least 6 character";
                        }
                        return null;
                      },
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                      decoration: InputDecoration(
                        filled: true, //<
                        fillColor: Colors.white,
                        hintText: 'OTP',
                        hintStyle: const TextStyle(color: Colors.grey),
                        border: outline,
                        enabledBorder: outline,
                        errorBorder: outline,
                        focusedBorder: outline,
                        disabledBorder: outline,
                      ),
                      onEditingComplete: () {
                        focusNode.unfocus();
                      },
                      onFieldSubmitted: (value) {
                        focusNode.unfocus();
                      },
                      onSaved: (newValue) {
                        focusNode.unfocus();
                      }),
                  const Gap(15),
                  const Gap(25),
                  SizedBox(
                    width: size.width,
                    height: size.height * 0.055,
                    child: ElevatedButton(
                      style: btnStyle,
                      onPressed: () {},
                      child: const Text(
                        'Verify',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
