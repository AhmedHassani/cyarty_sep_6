import "package:cyarty/common_lib.dart";
import "package:cyarty/model/user_type.dart";
import "package:cyarty/model/request/login_request.dart";
import "package:cyarty/phone_number.dart";
import "package:cyarty/repository/login_repository.dart";
import "package:cyarty/views/forget/forgot_password_page.dart";
import "package:cyarty/views/login/authentication_provider.dart";
import "package:cyarty/views/login/faker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/register/register_page.dart";
import "package:cyarty/views/verify/verify_page.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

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
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
      ),
      backgroundColor: Colors.white,
      body: FormBody(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        formKey: formKey,
        children: [
          InkWell(
            onTap: !kDebugMode
                ? null
                : () {
                    phone.text = AppFaker.phone;
                    password.text = AppFaker.password;
                  },
            onLongPress: () {
              phone.text = AppFaker.myPhone;
              password.text = AppFaker.password;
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
            child: PhoneNumberFormField(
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
                            phone: PhoneNumber.toCountryIraq(phone.text),
                            password: password.value.text,
                          ),
                        ),
                      );

                      EasyLoading.dismiss();

                      state.value.whenOrNull(
                        data: (data) async {
                          await ref
                              .read(authenticationProvider.notifier)
                              .update((_) => data);
                        },
                        error: (error, stackTrace) => castDioException(
                          error: error,
                          stackTrace: stackTrace,
                          apiError: (response) {
                            errorMessages.value = response.messages;
                            EasyLoading.showError(response.userMessage);
                            if (response.userMessage == "Verify your account") {
                              Get.to(VerifyPage.new);
                            }
                          },
                          orElse: () {
                            EasyLoading.showError(l10n.defaultErrorMessage);
                          },
                        ),
                      );
                    },
              child: Text(l10n.login),
            ),
          ),
          if (kDebugMode)
            Padding(
              padding: padding,
              child: TextButton(
                onPressed: state.value.isLoading
                    ? null
                    : () async {
                        const data = LoginResponse(
                          id: 9,
                          token:
                              "2|uWrzdbQzEL91lgf0IDr4BumHNujI4c10DHAZI5ru6ce39c53",
                          name: "محمد اثير",
                          type: UserType.customer,
                          phone: "+9647707868927",
                          email: null,
                          storagePrefix: "/storage/",
                          images: [],
                          serviceType: null,
                          service: null,
                        );

                        await ref
                            .read(authenticationProvider.notifier)
                            .update((state) => data);

                        Get.back();
                      },
                child: const Text("Fake Login"),
              ),
            ),
        ],
      ),
    );
  }
}
