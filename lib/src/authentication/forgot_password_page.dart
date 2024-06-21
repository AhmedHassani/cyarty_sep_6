import "package:cyarty/common_lib.dart";
import 'package:cyarty/faker.dart';
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import 'login_repository.dart';

@RoutePage()
class ForgotPasswordPage extends HookConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot<ForgotPasswordResponse>();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final phone = useTextEditingController();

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
            optional: false,
          ),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) {
                return;
              }

              EasyLoading.show();
              final body = ForgotPasswordRequest(
                phone: PhoneNumber.toDialIraq(phone.text),
              );

              await state(
                ref.read(loginRepositoryProvider).forgetPassword(body),
              );

              EasyLoading.dismiss();

              state.value.whenOrNull(
                data: (data) {
                  context.router.replace(
                    ResetPasswordRoute(
                      phone: phone.text,
                      otp: data.otp,
                    ),
                  );
                },
                error: (error, stackTrace) {
                  context.router.popForced();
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
            child: Text(l10n.forgotPasswordVerify),
          ),
        ],
      ),
    );
  }
}
