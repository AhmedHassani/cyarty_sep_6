import "package:cyarty/config/functions.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/request/register_request.dart";
import "package:cyarty/repository/register_repository.dart";
import "package:cyarty/views/login/faker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:get/get.dart";
import "package:iconsax/iconsax.dart";
import "package:useful_hook/useful_hook.dart";

class RegisterPage extends HookWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = useAsyncState<RegisterResponse>();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final userType = useState(UserType.customer);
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
          gap: 20,
          children: [
            InkWell(
              onTap: !kDebugMode
                  ? null
                  : () {
                      fullName.text = Faker.name;
                      phone.text = Faker.phone;
                      password.text = Faker.password;
                      confirmPassword.text = Faker.password;
                    },
              onLongPress: () {
                fullName.text = Faker.name;
                phone.text = Faker.randomPhone();
                password.text = Faker.password;
                confirmPassword.text = Faker.password;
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
            PhoneFormField(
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
                  deviceId: deviceIdentifier,
                  phone: toCountryPhoneNumber(phone.text),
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
                  },
                  error: (error, stackTrace) => castDioException(
                    error: error,
                    stackTrace: stackTrace,
                    apiError: (response) {
                      errorMessages.value = response.message;
                      EasyLoading.showError(response.userMessage);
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
      ),
    );
  }
}
