import "package:cyarty/common_lib.dart";
import 'package:cyarty/faker.dart';
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter/gestures.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:url_launcher/url_launcher_string.dart";

import 'register_repository.dart';

@RoutePage()
class RegisterPage extends HookConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot<RegisterResponse>();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final privacyAgree = useState(false);
    final userType = useState(UserType.values.first);
    final fullName = useTextEditingController();
    final phone = useTextEditingController();
    final password = useTextEditingController();
    final confirmPassword = useTextEditingController();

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
        actions: [
          if (kDebugMode)
            IconButton(
              onPressed: () {
                fullName.text = "Mohammed";
                phone.text = "07724455998";
                password.text = "12345678";
                confirmPassword.text = password.text;
                userType.value = UserType.customer;
              },
              icon: const Icon(Icons.flutter_dash),
            ),
        ],
      ),
      body: FormBody(
        formKey: formKey,
        padding: const EdgeInsets.symmetric(
          vertical: 12.0,
          horizontal: 14,
        ),
        spacing: 20,
        children: [
          InkWell(
            onTap: !kDebugMode
                ? null
                : () {
                    fullName.text = AppFaker.name;
                    phone.text = AppFaker.phone;
                    password.text = AppFaker.password;
                    confirmPassword.text = AppFaker.password;
                  },
            onLongPress: () {
              fullName.text = AppFaker.name;
              phone.text = AppFaker.randomPhone();
              password.text = AppFaker.password;
              confirmPassword.text = AppFaker.password;
            },
            child: Text(
              l10n.signUp,
              style: TextStyle(
                fontSize: 44,
                color: colorScheme.onBackground,
              ),
            ),
          ),
          TextFormField(
            controller: fullName,
            keyboardType: TextInputType.text,
            validator: context.validator(optional: false).build(),
            decoration: InputDecoration(
              errorText: errorMessages.value["name"]?.firstOrNull,
              labelText: l10n.fullName,
              prefixIcon: const Icon(Iconsax.user),
            ),
          ),
          PhoneNumberFormField(
            controller: phone,
            optional: false,
            errorText: errorMessages.value["phone"]?.firstOrNull,
          ),
          PasswordFormField(
            controller: password,
            errorText: errorMessages.value["password"]?.firstOrNull,
          ),
          PasswordFormField(
            errorText: errorMessages.value["c_password"]?.firstOrNull,
            controller: confirmPassword,
            mainPasswordController: password,
            labelText: l10n.confirmPassword,
          ),
          PrivacyCheckBoxTile(
            value: privacyAgree.value,
            onChanged: privacyAgree.maybeUpdate,
          ),
          RowSeparated(
            separatorBuilder: (_) => const Gap(15),
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final type in UserType.values)
                Expanded(
                  child: Row(
                    children: [
                      Radio(
                        activeColor: colorScheme.secondary,
                        value: type,
                        groupValue: userType.value,
                        onChanged: userType.maybeUpdate,
                      ),
                      Text(
                        switch (type) {
                          UserType.customer => l10n.customer,
                          UserType.vendor => l10n.serviceProvider,
                        },
                        style: TextStyle(
                          fontSize: 14,
                          color: userType.value == type
                              ? colorScheme.onSurface
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) {
                return;
              }

              EasyLoading.show();
              final body = RegisterRequest(
                name: fullName.text,
                email: null,
                deviceId: ref.read(getDeviceIdProvider),
                phone: PhoneNumber.toDialIraq(phone.text),
                password: password.text,
                cPassword: password.text,
                userType: userType.value,
              );

              await state(ref.read(registerRepositoryProvider).register(body));

              EasyLoading.dismiss();
              state.value.whenOrNull(
                data: (data) {
                  errorMessages.value = {};
                  EasyLoading.showSuccess(l10n.registeredSuccessfully);

                  context.router.push(
                    VerifyRoute(phone: phone.text),
                  );
                },
                error: (error, stackTrace) => castDioException(
                  error: error,
                  stackTrace: stackTrace,
                  apiError: (response) {
                    errorMessages.value = response.messages;
                    showErrorMessage(
                      context: context,
                      message: response.userMessage,
                    );

                    final errorMessage =
                        response.messages["error"]?.firstOrNull;

                    switch (errorMessage) {
                      case RegisterExceptions.isNotVerifiedError:
                        context.router.push(
                          VerifyRoute(phone: phone.text),
                        );
                    }
                  },
                  orElse: () {
                    showErrorMessage(
                      context: context,
                      message: l10n.defaultErrorMessage,
                    );
                  },
                ),
              );
            },
            child: Text(l10n.signUp),
          ),
        ],
      ),
    );
  }
}

class RegisterExceptions {
  static const String isNotVerifiedError = "Verify your account";
}

class PrivacyCheckBoxTile extends StatelessWidget {
  const PrivacyCheckBoxTile({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return FormField(
      initialValue: value,
      validator: (value) {
        if (value == false) {
          return l10n.validationPrivacyAgreement;
        }

        return null;
      },
      builder: (field) {
        return CheckboxListTile(
          title: Text.rich(
            TextSpan(
              text: l10n.privacyMessage1,
              children: [
                TextSpan(
                  text: l10n.privacyMessage2,
                  style: TextStyle(color: colorScheme.secondary),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      launchUrlString("https://cyarty.com/privacy");
                    },
                ),
              ],
            ),
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.onBackground,
            ),
          ),
          subtitle: !field.hasError
              ? null
              : Text(
                  field.errorText ?? "",
                  style: TextStyle(fontSize: 10, color: colorScheme.error),
                ),
          controlAffinity: ListTileControlAffinity.leading,
          value: value,
          onChanged: (value) {
            onChanged(value);
            field.didChange(value);
            field.validate();
            field.save();
          },
        );
      },
    );
  }
}
