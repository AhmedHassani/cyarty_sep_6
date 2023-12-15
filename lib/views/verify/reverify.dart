import "dart:async";

import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/verify_controller.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:flutter/material.dart";

import "package:get/get.dart";

class ReverifyPage extends StatefulWidget {
  const ReverifyPage({
    super.key,
    required this.phone,
  });

  final String phone;

  @override
  State<ReverifyPage> createState() => _ReverifyPageState();
}

class _ReverifyPageState extends State<ReverifyPage> {
  VerifyController verifyController =
      Get.put<VerifyController>(VerifyController());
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
    final size = MediaQuery.sizeOf(context);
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
                    "Verify",
                    style: TextStyle(fontSize: 32, color: Colors.white),
                  ),
                  const SizedBox.square(dimension: 50),
                  const Center(
                    child: Text(
                      "We have sent a 6 digit OTP to your phone",
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                  const SizedBox.square(dimension: 20),
                  TextFormField(
                    focusNode: focusNode,
                    controller: verifyController.otpController.value,
                    validator: (String? value) {
                      if (value!.length < 6 || value.length > 6) {
                        return "otp should be 6 digits";
                      }
                      return null;
                    },
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                    decoration: InputDecoration(
                      filled: true, //<
                      fillColor: Colors.white,
                      hintText: "OTP",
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
                    },
                  ),
                  const SizedBox.square(dimension: 10),
                  Center(
                    child: Text(
                      "00:${myDuration.inSeconds}",
                      style: const TextStyle(
                        color: Color(0xff999999),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox.square(dimension: 10),
                  const Spacer(),
                  SizedBox(
                    width: size.width,
                    height: size.height * 0.055,
                    child: ElevatedButton(
                      style: buttonStyle,
                      onPressed: enabled
                          ? () async {
                              bool success = await verifyController.verify(
                                context,
                                widget.phone,
                              );
                              if (success) {
                                _timer.cancel();
                                Get.offAll(const LoginPage());
                              }
                            }
                          : null,
                      child: const Text(
                        "Verify",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox.square(dimension: 25),
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        if (!enabled) {
                          bool success = await verifyController.resendOtp(
                            context,
                            widget.phone,
                          );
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
                        "Resend",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: enabled ? Colors.grey : Colors.white,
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
    );
  }
}
