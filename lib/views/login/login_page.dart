import "dart:convert";

import "package:cyarty/config/constant.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/request/login_request.dart";
import "package:cyarty/views/forget/forget_password.dart";
import "package:cyarty/views/register/register.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:useful_hook/useful_hook.dart";

R castDioError<R>({
  required Object? error,
  required StackTrace stackTrace,
  required R Function(String userMessage, String message) apiError,
  required R Function() orElse,
}) {
  if (error is DioError) {
    final response = error.response;
    if (response == null) {
      return orElse();
    } else if (response.data) {
      return apiError(
        response.data["user_message"],
        response.data["message"],
      );
    } else {
      return orElse();
    }
  } else {
    return orElse();
  }
}

class _LoginRepository {
  final Dio _dio;

  _LoginRepository({required Dio dio}) : _dio = dio;

  Future<LoginResponse> login(LoginRequest body) async {
    final data = json.encode(body.toJson());
    final response = await _dio.post("auth/login", data: data);
    return LoginResponse.fromJson(response.data);
  }
}

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.sizeOf(context);

    final l10n = context.l10n;

    final loginState = useAsyncState<LoginResponse>();
    final formKey = useFormKey();

    final phoneController = useTextEditingController();
    final passwordController = useTextEditingController();

    final passwordNode = useFocusNode();

    login() async {
      final phone = toCountryPhoneNumber(phoneController.text);

      EasyLoading.show();
      await loginState(
        _LoginRepository(dio: Network.dio).login(
          LoginRequest(
            phone: phone,
            password: passwordController.value.text,
          ),
        ),
      );

      EasyLoading.dismiss();

      loginState.value.whenOrNull(
        data: (data) {},
      );
      // result.fold((l) {
      //   l.errors.forEach((key, value) {
      //     print(value.first["error"]);
      //     if (value.first["error"] == "Verify your account") {
      //       Get.offAll(
      //         () => ReverifyPage(
      //           phone: phone,
      //         ),
      //       );
      //     }
      //     Get.snackbar(
      //       "خطآ",
      //       value.first["error"],
      //       snackPosition: SnackPosition.BOTTOM,
      //     );
      //   });
      // }, (r) async {
      //   EasyLoading.dismiss();

      //   });
    }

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
                        l10n.signIn,
                        style: const TextStyle(
                          fontSize: 44,
                          color: primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox.square(dimension: 70),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Spacer(),
                        l10n.localeName == "ar"
                            ? Assets.images.editnew2.image(
                                height: size.height * 0.22,
                              )
                            : Assets.images.editnew.image(
                                height: size.height * 0.22,
                              ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.only(right: 14, left: 14),
                      child: TextFormField(
                        controller: phoneController,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.phoneNumber,
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                          ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Assets.images.iraq.image(width: 30),
                                const SizedBox.square(dimension: 10),
                                const Text("+964"),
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
                            return l10n.phoneNumberShouldBeAtLeast_10Number;
                          }
                          return null;
                        },
                      ),
                    ),
                    // IntlPhoneField(
                    //   //countries: const ['IQ'],
                    //   controller: phoneController.value,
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
                        controller: passwordController,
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
                          passwordNode.unfocus();
                        },
                        onFieldSubmitted: (value) {
                          passwordNode.unfocus();
                        },
                        onSaved: (newValue) {
                          passwordNode.unfocus();
                        },
                      ),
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
                              fontSize: 14,
                              color: primaryColor,
                            ),
                            children: <InlineSpan>[
                              TextSpan(
                                text: "Register Now".tr,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: secondaryColor,
                                ),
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
                              borderRadius: BorderRadius.circular(15),
                            ),
                            backgroundColor: primaryColor,
                          ),
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              login();
                            }
                          },
                          child: Text(
                            "LOGIN".tr,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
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

  String toCountryPhoneNumber(String phone) {
    if (phone.startsWith("0")) {
      return phone.replaceFirst("0", "+964");
    } else if (phone.startsWith("+964")) {
      return phone;
    } else {
      return "+964$phone";
    }
  }
}
