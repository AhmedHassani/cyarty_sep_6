import 'dart:math';

import "package:cyarty/common_lib.dart";
import 'package:cyarty/faker.dart';
import 'package:cyarty/src/authentication/forgot_password_page.dart';
import 'package:cyarty/src/authentication/register_page.dart';
import 'package:cyarty/src/profile/profile.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import 'login_repository.dart';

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

    const padding = EdgeInsets.symmetric(horizontal: 14);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
      ),
      backgroundColor: colorScheme.background,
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
                  color: colorScheme.onBackground,
                ),
              ),
            ),
          ),
          const SizedBox.square(dimension: 70),
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: Transform(
              alignment: Alignment.center,
              transform: Directionality.of(context) == TextDirection.ltr
                  ? Matrix4.rotationY(0)
                  : Matrix4.rotationY(pi),
              child: Assets.images.loginShape.image(
                width: 180,
                height: 180,
                fit: BoxFit.cover,
              ),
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
          InkWell(
            onTap: () {
              Navigator.of(context).pushRoute(const RegisterPage());
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              child: Text.rich(
                TextSpan(
                  text: "${l10n.donTHaveAnAccount}  ",
                  style: TextStyle(
                    fontSize: 14,
                    color: colorScheme.onBackground,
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
          InkWell(
            onTap: () {
              Navigator.of(context).pushRoute(const ForgotPasswordPage());
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              child: Text(
                l10n.forgetPassword,
                style: TextStyle(color: colorScheme.secondary),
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

                      EasyLoading.show();
                      final body = LoginRequest(
                        phone: PhoneNumber.toCountryIraq(phone.text),
                        password: password.value.text,
                      );
                      await state(
                        ref.read(loginRepositoryProvider).login(body),
                      );

                      EasyLoading.dismiss();

                      state.value.whenOrNull(
                        data: (data) async {
                          switch (data.type) {
                            case UserType.customer:
                              await login(ref: ref, data: data);
                              Navigator.of(context).pushMainRoute();
                            case UserType.vendor:
                              if (data.service == null) {
                                Navigator.of(context).pushRoute(
                                  VendorCompleteProfilePage(
                                    authentication: data,
                                  ),
                                );
                              } else {
                                await login(ref: ref, data: data);
                                Navigator.of(context).pushMainRoute();
                              }
                          }
                        },
                        error: (error, stackTrace) => castDioException(
                          error: error,
                          stackTrace: stackTrace,
                          apiError: (response) {
                            errorMessages.value = response.messages;
                            EasyLoading.showError(response.userMessage);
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
              child: FilledButton(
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

                        Navigator.of(context).pop();
                      },
                child: const Text("Fake Login"),
              ),
            ),
        ],
      ),
    );
  }
}

Future<void> login({
  required WidgetRef ref,
  required LoginResponse data,
}) async {
  try {
    await ref.read(authenticationProvider.notifier).update((_) => data);
    final firebaseToken = await FirebaseMessaging.instance.getToken();

    if (firebaseToken != null) {
      await ref
          .read(loginRepositoryProvider)
          .updateToken(firebaseToken: firebaseToken, token: data.token);
    }
  } finally {}
}
