import "package:cyarty/common_lib.dart";
import "package:cyarty/model/request/register_request.dart";
import "package:cyarty/model/user_type.dart";
import "package:cyarty/phone_number.dart";
import "package:cyarty/repository/register_repository.dart";
import "package:cyarty/views/login/faker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/verify/verify_page.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";

import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";

class RegisterPage extends HookConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState<RegisterResponse>();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final userType = useState(UserType.values.first);
    final fullName = useTextEditingController();
    final phone = useTextEditingController();
    final password = useTextEditingController();
    final confirmPassword = useTextEditingController();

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
        gap: 20,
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
            validator: (value) {
              if (value != null && value.isEmpty) {
                return l10n.fullNameShouldNotBeEmpty;
              }
              return null;
            },
            style: TextStyle(
              fontSize: 16,
              color: colorScheme.onSurface,
            ),
            decoration: InputDecoration(
              errorText: errorMessages.value["name"]?.firstOrNull,
              hintText: l10n.fullName,
              prefixIcon: const Icon(Iconsax.user),
            ),
          ),
          PhoneNumberFormField(
            controller: phone,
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
          RowPadded(
            gap: 15,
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
                        onChanged: userType.updateNullable,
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
                phone: PhoneNumber.toCountryIraq(phone.text),
                password: password.text,
                cPassword: password.text,
                userType: userType.value,
              );

              await state(RegisterRepository2.instance.register(body));

              EasyLoading.dismiss();
              state.value.whenOrNull(
                data: (data) {
                  errorMessages.value = {};
                  EasyLoading.showSuccess(l10n.registeredSuccessfully);

                  Navigator.of(context).pushRoute(
                    VerifyPage(phone: phone.text),
                  );
                },
                error: (error, stackTrace) => castDioException(
                  error: error,
                  stackTrace: stackTrace,
                  apiError: (response) {
                    errorMessages.value = response.messages;
                    EasyLoading.showError(response.userMessage);
                    print(response.toJson());
                    final errorMessage =
                        response.messages["error"]?.firstOrNull;

                    switch (errorMessage) {
                      case RegisterExceptions.isNotVerifiedError:
                        Navigator.of(context).pushRoute(
                          VerifyPage(phone: phone.text),
                        );
                        break;
                    }
                  },
                  orElse: () {
                    EasyLoading.showError(l10n.defaultErrorMessage);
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
