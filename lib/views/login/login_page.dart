import "package:cyarty/config/constant.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/request/login_request.dart";
import "package:cyarty/repository/login_repository.dart";
import "package:cyarty/views/forget/forgot_password_page.dart";
import "package:cyarty/views/login/faker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/register/register_page.dart";
import "package:cyarty/views/verify/verify_page.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:useful_hook/useful_hook.dart";

class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState<LoginResponse>();
    final formKey = useFormKey();
    final errorMessages = useState<Map<String, List<String>>>({});

    final phone = useTextEditingController();
    final password = useTextEditingController();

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
                      phone.text = Faker.phone;
                      password.text = Faker.password;
                    },
              onLongPress: () {
                phone.text = Faker.myPhone;
                password.text = Faker.password;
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
              child: PhoneFormField(
                controller: phone,
                errorText: errorMessages.value["phone"]?.firstOrNull,
              ),
            ),
            Padding(
              padding: padding,
              child: PasswordFormField(controller: password),
            ),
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
            const SizedBox.square(),
            Padding(
              padding: padding,
              child: InkWell(
                onTap: () => Get.to(ForgotPasswordPage.new),
                child: Text(
                  l10n.forgetPassword,
                  style: TextStyle(color: colorScheme.secondary),
                ),
              ),
            ),
            const SizedBox.square(),
            Padding(
              padding: padding,
              child: FilledButton(
                onPressed: state.value.isLoading
                    ? null
                    : () async {
                        if (!formKey.currentState!.validate()) return;

                        EasyLoading.show();
                        await state(
                          LoginRepository2.instance.login(
                            LoginRequest(
                              phone: toCountryPhoneNumber(phone.text),
                              password: password.value.text,
                            ),
                          ),
                        );

                        EasyLoading.dismiss();

                        state.value.whenOrNull(
                          data: (data) {
                            print(data);
                          },
                          error: (error, stackTrace) => castDioException(
                            error: error,
                            stackTrace: stackTrace,
                            apiError: (response) {
                              errorMessages.value = response.message;
                              EasyLoading.showError(response.userMessage);
                              if (response.userMessage ==
                                  "Verify your account") {
                                Get.to(VerifyPage.new);
                              }
                            },
                            orElse: () {
                              EasyLoading.showError(l10n.defaultErrorMessage);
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
            Padding(
              padding: padding,
              child: FilledButton(
                onPressed: state.value.isLoading
                    ? null
                    : () async {
                        if (!formKey.currentState!.validate()) return;

                        final tokenBox = Get.find<Box>(tag: tokenTag);
                        tokenBox.put(
                          tokenTag,
                          "2|uWrzdbQzEL91lgf0IDr4BumHNujI4c10DHAZI5ru6ce39c53",
                        );
                        tokenBox.put(idTag, 9);
                        tokenBox.put(typeTag, "customer");
                      },
                child: Text(
                  "Fake Login",
                  style: TextStyle(
                    fontSize: 16,
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PasswordFormField extends HookWidget {
  const PasswordFormField({
    super.key,
    required this.controller,
    this.mainPasswordController,
    this.labelText,
    this.errorText,
  });

  final TextEditingController controller;
  final TextEditingController? mainPasswordController;
  final String? labelText;
  final String? errorText;
  @override
  Widget build(BuildContext context) {
    final obscure = useState(false);
    return ValueListenableBuilder(
      valueListenable: mainPasswordController ?? controller,
      builder: (context, value, child) {
        return TextFormField(
          obscureText: obscure.value,
          controller: controller,
          validator: (value) {
            if (value == null || value.length < 6) {
              return context.l10n.passwordShouldBeAtLeast_6Digits;
            }
            if (mainPasswordController != null &&
                value != mainPasswordController!.text) {
              return context.l10n.passwordMustBeSameAsAbove;
            }
            return null;
          },
          style: TextStyle(
            fontSize: 16,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            errorText: errorText,
            hintText: labelText ?? context.l10n.password,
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
        );
      },
    );
  }
}
