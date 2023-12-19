import "package:cyarty/common_lib.dart";
import "package:cyarty/model/request/forgot_password.dart";
import "package:cyarty/phone_number.dart";
import "package:cyarty/repository/login_repository.dart";
import "package:cyarty/views/login/faker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/reset/reset_password_page.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

class ForgotPasswordPage extends HookConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState<ForgotPasswordResponse>();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final phone = useTextEditingController();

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
          onPressed: Navigator.of(context).pop,
        ),
      ),
      body: FormBody(
        formKey: formKey,
        padding: const EdgeInsets.symmetric(
          vertical: 12.0,
          horizontal: 14,
        ),
        children: [
          InkWell(
            onTap: !kDebugMode
                ? null
                : () {
                    phone.text = AppFaker.phone;
                  },
            onLongPress: () {
              phone.text = AppFaker.myPhone;
            },
            child: Text(
              l10n.forgotPassword,
              style: TextStyle(
                fontSize: 44,
                color: colorScheme.onBackground,
              ),
            ),
          ),
          const SizedBox.square(dimension: 35),
          PhoneNumberFormField(
            controller: phone,
            errorText: errorMessages.value["phone"]?.firstOrNull,
          ),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;

              showDefaultDialog(
                context: context,
                title: "",
                content: const Center(child: CircularProgressIndicator()),
              );

              await state(
                LoginRepository2.instance.forgetPassword(
                  ForgotPasswordRequest(
                    phone: PhoneNumber.toCountryIraq(phone.text),
                  ),
                ),
              );

              state.value.whenOrNull(
                data: (data) {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushRoute(
                    ResetPasswordPage(
                      phone: phone.text,
                      otp: data.otp,
                    ),
                  );
                },
                error: (error, stackTrace) {
                  Navigator.of(context).pop();
                  return castDioException(
                    error: error,
                    stackTrace: stackTrace,
                    apiError: (response) {
                      errorMessages.value = response.messages;
                      EasyLoading.showError(response.userMessage);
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
    );
  }
}
