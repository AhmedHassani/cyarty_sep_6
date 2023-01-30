import 'dart:async';

import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/login_controller.dart';
import 'package:cyarty/controller/register_controller.dart';
import 'package:cyarty/views/login/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class VerifyPage extends StatefulWidget {
  const VerifyPage({super.key});
  @override
  State<VerifyPage> createState() => _VerifyPageState();
}

class _VerifyPageState extends State<VerifyPage> {
  RegisterController registerController = Get.find<RegisterController>();

  FocusNode focusNode = FocusNode();
  late Timer _timer;
  bool enabled = true;
  Duration myDuration = const Duration(minutes: 1);

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      const reduceSecondsBy = 1;
      setState(() {
        final seconds = myDuration.inSeconds - reduceSecondsBy;
        if (seconds < 0) {
          enabled = false;
          _timer.cancel();
        } else {
          myDuration = Duration(seconds: seconds);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            height: size.height * 0.8,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 32, color: Colors.white),
                  ),
                  const Gap(50),
                  const Center(
                    child: Text(
                      'We have sent a 6 digit OTP to your phone',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                  const Gap(20),
                  TextFormField(
                      focusNode: focusNode,
                      controller: registerController.otpController.value,
                      validator: (String? value) {
                        if (value!.length < 6 || value.length > 6) {
                          return "otp should be 6 digits";
                        }
                        return null;
                      },
                      style: const TextStyle(color: Colors.grey, fontSize: 16),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9]'))
                      ],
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
                  const Gap(10),
                  Center(
                      child: Text(
                    '00:${myDuration.inSeconds}',
                    style:
                        const TextStyle(color: Color(0xff999999), fontSize: 14),
                  )),
                  const Gap(10),
                  const Spacer(),
                  SizedBox(
                    width: size.width,
                    height: size.height * 0.055,
                    child: ElevatedButton(
                      style: btnStyle,
                      onPressed: enabled
                          ? () async {
                              if (registerController
                                      .otpController.value.text.length <
                                  6) {
                                Get.snackbar(
                                  'خطآ',
                                  'يجب ان يحتوي الرمز على ٦ احرف او ارقام',
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                              } else {
                                bool success =
                                    await registerController.verify();
                                if (success) {
                                  _timer.cancel();
                                  //                                   tokenBox.put('register', true);
                                  // tokenBox.put('phone', phoneController.value.text);
                                  // tokenBox.put('password', passwordController.value.text);
                                  if (registerController.tokenBox
                                      .get('register')) {
                                    LoginController controller =
                                        Get.put<LoginController>(
                                            LoginController());
                                    controller.login2(
                                        registerController.tokenBox
                                            .get('phone'),
                                        registerController.tokenBox
                                            .get('password'));
                                  } else {
                                    Get.offAll(LoginPage());
                                  }
                                }
                              }
                            }
                          : null,
                      child: const Text(
                        'Verify',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ),
                  ),
                  const Gap(25),
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        if (!enabled) {
                          bool success = await registerController.resendOtp();
                          if (success) {
                            setState(() {
                              enabled = true;
                              myDuration = const Duration(minutes: 1);
                              _timer = Timer.periodic(
                                  const Duration(seconds: 1), (timer) {
                                const reduceSecondsBy = 1;
                                setState(() {
                                  final seconds =
                                      myDuration.inSeconds - reduceSecondsBy;
                                  if (seconds < 0) {
                                    enabled = false;
                                    _timer.cancel();
                                  } else {
                                    myDuration = Duration(seconds: seconds);
                                  }
                                });
                              });
                            });
                          }
                        }
                      },
                      child: Text(
                        'Resend',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: enabled ? Colors.grey : Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
