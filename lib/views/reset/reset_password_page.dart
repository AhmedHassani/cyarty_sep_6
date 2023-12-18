import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/core/api_response.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/model/request/new_password_request.dart";
import "package:cyarty/repository/login_repository.dart";
import "package:cyarty/views/login/faker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:flutter/material.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:get/get.dart";
import "package:iconsax/iconsax.dart";
import "package:useful_hook/useful_hook.dart";

class ResetPasswordPage extends HookWidget {
  const ResetPasswordPage({
    super.key,
    required this.phone,
    required this.otp,
  });

  final String phone;
  final String otp;

  @override
  Widget build(BuildContext context) {
    final state = useAsyncState<ApiDataResponse>();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final newPassword = useTextEditingController();
    final otpResetController = useTextEditingController();

    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.adaptive.arrow_back,
            color: colorScheme.onBackground,
          ),
          onPressed: Get.back,
        ),
      ),
      body: SafeArea(
        child: FormBody(
          formKey: formKey,
          padding: const EdgeInsets.symmetric(
            vertical: 12.0,
            horizontal: 14,
          ),
          gap: 14,
          children: [
            InkWell(
              onTap: () {
                newPassword.text = AppFaker.password;
                otpResetController.text = otp;
              },
              child: Text(
                l10n.forgotPassword,
                style: TextStyle(
                  fontSize: 44,
                  color: colorScheme.onBackground,
                ),
              ),
            ),
            PasswordFormField(
              controller: newPassword,
              labelText: l10n.newPassword,
              errorText: errorMessages.value["new_password"]?.firstOrNull,
            ),
            TextFormField(
              controller: otpResetController,
              keyboardType: TextInputType.text,
              validator: (value) {
                if (value != null || value!.length < 6 || value.length > 6) {
                  return l10n.otpShouldBe_6Digits;
                }
                return null;
              },
              style: TextStyle(
                fontSize: 16,
                color: colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                errorText: errorMessages.value["otp"]?.firstOrNull,
                hintText: l10n.otp,
                prefixIcon: const Icon(Iconsax.mobile),
              ),
            ),
            FilledButton(
              style: buttonStyle,
              onPressed: () async {
                Get.defaultDialog(
                  title: "",
                  content: const Center(child: CircularProgressIndicator()),
                );
                final body = ResetPasswordRequest(
                  newPassword: newPassword.value.text,
                  phone: toIraqCountryPhoneNumber(phone),
                  otp: otpResetController.value.text,
                );
                await state(LoginRepository2.instance.resetPassword(body));

                Get.back();

                state.value.whenOrNull(
                  data: (data) {
                    EasyLoading.showSuccess(l10n.passwordResetSuccessfully);
                    Get.offAll(() => const LoginPage());
                  },
                  error: (error, stackTrace) {
                    castDioException(
                      error: error,
                      stackTrace: stackTrace,
                      apiError: (response) {
                        errorMessages.value = response.message;
                        showError(
                          context: context,
                          message: response.userMessage,
                        );
                      },
                      orElse: () {
                        EasyLoading.showError(l10n.defaultErrorMessage);
                      },
                    );
                  },
                );
              },
              child: Text(l10n.verify),
            ),
          ],
        ),
      ),
    );
  }
}
