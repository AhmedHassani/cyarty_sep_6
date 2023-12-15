import "dart:convert";

import "package:cyarty/core/network_manager.dart";
import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/request/login_request.dart";
import "package:cyarty/model/request/new_password_request.dart";
import "package:cyarty/views/forget/forget_password.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/register/register.dart";
import "package:dio/dio.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:useful_hook/useful_hook.dart";

R castDioException<R>({
  required Object? error,
  required StackTrace? stackTrace,
  required R Function(String userMessage, String message) apiError,
  required R Function() orElse,
}) {
  if (error is DioException) {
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
    final data = body.toJson();
    final response = await _dio.post(
      "auth/login",
      data: data,
    );
    return LoginResponse.fromJson(response.data);
  }

  Future<Map<String, dynamic>> forgetPassword(String phone) async {
    var formData = json.encode({"phone": phone});
    final response = await _dio.post(
      "auth/forgetPassword",
      data: formData,
    );
    return response.data;
  }

  Future<Map<String, dynamic>> updateToken(String token) async {
    var formData = json.encode({"fcm_token": token});
    final response = await _dio.put(
      "users/fcm/update",
      data: formData,
    );

    return response.data;
  }

  Future<Map<String, dynamic>> resetPassword(NewPasswordRequest body) async {
    final formData = json.encode({
      "new_password": body.newPassword,
      "otp": body.otp,
      "phone": body.phone,
    });

    final response = await _dio.post(
      "auth/newPassword",
      data: formData,
    );

    return response.data;
  }
}

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginState = useAsyncState<LoginResponse>();
    final formKey = useFormKey();

    final phoneController = useTextEditingController();
    final passwordController = useTextEditingController();
    final obscure = useState(false);

    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final size = MediaQuery.sizeOf(context);

    const padding = EdgeInsets.symmetric(horizontal: 14);

    return Scaffold(
      body: SafeArea(
        child: FormBody(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          formKey: formKey,
          children: [
            InkWell(
              onTap: !kDebugMode
                  ? null
                  : () {
                      phoneController.text = "07713456677";
                      passwordController.text = "123!@#Aa";
                    },
              child: Padding(
                padding: padding,
                child: Text(
                  l10n.signIn,
                  style: TextStyle(
                    fontSize: 44,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ),
            const SizedBox.square(dimension: 70),
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: l10n.localeName == "ar"
                  ? Assets.images.editnew2.image(
                      height: size.height * 0.22,
                    )
                  : Assets.images.editnew.image(
                      height: size.height * 0.22,
                    ),
            ),
            Padding(
              padding: padding,
              child: TextFormField(
                controller: phoneController,
                validator: (value) {
                  if (value == null || value.length < 10) {
                    return l10n.phoneNumberShouldBeAtLeast_10Number;
                  }
                  return null;
                },
                style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  hintText: l10n.phoneNumber,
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
                ),
              ),
            ),
            const SizedBox.square(dimension: 14),
            Padding(
              padding: padding,
              child: TextFormField(
                obscureText: obscure.value,
                controller: passwordController,
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return l10n.passwordShouldBeAtLeast_6Digits;
                  }
                  return null;
                },
                style: TextStyle(
                  fontSize: 16,
                  color: colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  hintText: l10n.password,
                  prefixIcon: const Icon(Iconsax.password_check),
                  suffixIcon: IconButton(
                    onPressed: () {
                      obscure.value = !obscure.value;
                    },
                    icon: Icon(
                      obscure.value ? Iconsax.eye : Iconsax.eye_slash,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox.square(dimension: 14),
            Padding(
              padding: padding,
              child: InkWell(
                onTap: () => Get.to(RegisterPage.new),
                child: Text.rich(
                  TextSpan(
                    text: "${l10n.donTHaveAnAccount} ",
                    style: TextStyle(
                      fontSize: 14,
                      color: colorScheme.primary,
                    ),
                    children: <InlineSpan>[
                      TextSpan(
                        text: l10n.registerNow,
                        style: TextStyle(
                          fontSize: 14,
                          color: colorScheme.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox.square(dimension: 5),
            Padding(
              padding: padding,
              child: InkWell(
                onTap: () => Get.to(ForgetPassword.new),
                child: Text(
                  l10n.forgetPassword,
                  style: TextStyle(color: colorScheme.secondary),
                ),
              ),
            ),
            const SizedBox.square(dimension: 25),
            Padding(
              padding: padding,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: loginState.value.isLoading
                    ? null
                    : () async {
                        if (!formKey.currentState!.validate()) return;

                        final phone =
                            toCountryPhoneNumber(phoneController.text);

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
                          data: (data) {
                            print(data);
                          },
                          error: (error, stackTrace) => castDioException(
                            error: error,
                            stackTrace: stackTrace,
                            apiError: (userMessage, message) {
                              EasyLoading.showError(userMessage);
                            },
                            orElse: () {
                              EasyLoading.showError("userMessage");
                            },
                          ),
                        );
                      },
                child: Text(
                  l10n.login,
                  style: TextStyle(
                    fontSize: 16,
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox.square(dimension: 14),
          ],
        ),
      ),
    );
  }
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
