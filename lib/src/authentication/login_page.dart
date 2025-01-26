import 'dart:math';

import "package:cyarty/common_lib.dart";
import 'package:cyarty/faker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_async_hook/flutter_async_hook.dart';
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import 'login_repository.dart';

@RoutePage()
class LoginPage extends HookConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot<LoginResponse>();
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
              transform: switch (Directionality.of(context)) {
                TextDirection.ltr => Matrix4.rotationY(0),
                TextDirection.rtl => Matrix4.rotationY(pi),
              },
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
              optional: false,
              errorText: errorMessages.value["phone"]?.firstOrNull,
            ),
          ),
          Padding(
            padding: padding,
            child: PasswordFormField(
              controller: password,
              errorText: errorMessages.value["password"]?.firstOrNull,
            ),
          ),
          InkWell(
            onTap: () {
              context.router.push(const RegisterRoute());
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
              context.router.push(const ForgotPasswordRoute());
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
                        phone: PhoneNumber.toDialIraq(phone.text),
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
                              context.router.replaceForced(const MainRoute());
                            case UserType.vendor:
                              if (data.service == null) {
                                context.router.replaceForced(
                                  VendorCompleteProfileRoute(
                                    authentication: data,
                                  ),
                                );
                              } else {
                                await login(ref: ref, data: data);
                                context.router.replaceForced(const MainRoute());
                              }
                          }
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
                          token:"2|uWrzdbQzEL91lgf0IDr4BumHNujI4c10DHAZI5ru6ce39c53",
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

                        context.router.popForced();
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
  await ref.read(authenticationProvider.notifier).update((_) => data);
  try {
    final String? firebaseToken = await FirebaseMessaging.instance.getToken();
    if (firebaseToken != null) {
      await ref
          .read(loginRepositoryProvider)
          .updateToken(firebaseToken: firebaseToken, token: data.token);
    }
  }catch(e){
    print("APNS token has not been set yet");
  }

}
