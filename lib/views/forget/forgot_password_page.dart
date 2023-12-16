import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/repository/login_repository.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/reset/reset.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:useful_hook/useful_hook.dart";

class ForgotPasswordPage extends HookConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState();
    final formKey = useFormKey();

    final phone = useTextEditingController();

    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    const padding = EdgeInsets.symmetric(horizontal: 14);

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
          children: [
            Text(
              l10n.forgotPassword,
              style: TextStyle(
                fontSize: 44,
                color: colorScheme.onBackground,
              ),
            ),
            const SizedBox.square(dimension: 35),
            Padding(
              padding: padding,
              child: PhoneFormField(controller: phone),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;

                Get.defaultDialog(
                  title: "",
                  content: const Center(child: CircularProgressIndicator()),
                );

                await state(
                  LoginRepository2.instance.forgetPassword(
                    toCountryPhoneNumber(phone.text),
                  ),
                );

                state.value.whenOrNull(
                  data: (data) {
                    Get.back();

                    if (data["success"]) {
                      Get.to(
                        () => ResetPasswordPage(
                          phone: phone.text,
                        ),
                      );
                    }
                  },
                  error: (error, stackTrace) {
                    Get.back();
                  },
                );
              },
              child: Text(l10n.verify),
            ),
          ],
        ),
      ),
    );
  }
}
