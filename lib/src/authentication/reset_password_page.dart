import "package:cyarty/common_lib.dart";
import 'package:cyarty/faker.dart';
import 'package:cyarty/src/authentication/authentication.dart';
import 'package:flutter_async_hook/flutter_async_hook.dart';
import "package:flutter_easyloading/flutter_easyloading.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';

@RoutePage()
class ResetPasswordPage extends HookConsumerWidget {
  const ResetPasswordPage({
    super.key,
    required this.phone,
    required this.otp,
  });

  final String phone;
  final String otp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final newPassword = useTextEditingController();
    final otpResetController = useTextEditingController();

    final l10n = context.l10n;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.adaptive.arrow_back,
            color: colorScheme.onBackground,
          ),
          onPressed: context.router.popForced,
        ),
      ),
      body: FormBody(
        formKey: formKey,
        padding: const EdgeInsets.symmetric(
          vertical: 12.0,
          horizontal: 14,
        ),
        spacing: 14,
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
          OtpFormField(controller: otpResetController),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) {
                return;
              }
              EasyLoading.show();
              final body = ResetPasswordRequest(
                newPassword: newPassword.value.text,
                phone: PhoneNumber.toDialIraq(phone),
                otp: otpResetController.value.text,
              );
              await state(
                ref.read(loginRepositoryProvider).resetPassword(body),
              );

              EasyLoading.dismiss();

              state.value.whenOrNull(
                data: (data) {
                  EasyLoading.showSuccess(l10n.passwordResetSuccessfully);

                  context.router.replaceForced(const LoginRoute());
                },
                error: (error, stackTrace) {
                  castDioException(
                    error: error,
                    stackTrace: stackTrace,
                    apiError: (response) {
                      errorMessages.value = response.messages;
                      showErrorMessage(
                        context: context,
                        message: response.userMessage,
                      );
                    },
                    orElse: () {
                      showErrorMessage(
                        context: context,
                        message: l10n.defaultErrorMessage,
                      );
                    },
                  );
                },
              );
            },
            child: Text(l10n.verify),
          ),
        ],
      ),
    );
  }
}
