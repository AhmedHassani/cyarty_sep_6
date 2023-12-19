import "package:cyarty/common_lib.dart";
import "package:cyarty/model/request/verify_request.dart";
import "package:cyarty/phone_number.dart";
import "package:cyarty/repository/register_repository.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/verify/otp/otp.dart";
import "package:flutter/services.dart";

import "package:hooks_riverpod/hooks_riverpod.dart";

const int _optLength = 6;
const Duration _otpResendDuration = Duration(minutes: 2);

class VerifyPage extends HookConsumerWidget {
  const VerifyPage({
    super.key,
    required this.phone,
  });

  final String phone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resendOtpState = useAsyncState();
    final checkOtpState = useAsyncState();
    final formKey = useFormKey();

    final otpController = useTextEditingController();
    final otpCountDownController = useCountDownController(
      duration: kDebugMode ? const Duration(seconds: 5) : _otpResendDuration,
    );

    final textTheme = Theme.of(context).textTheme;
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
      body: SafeArea(
        child: FormBody(
          padding: const EdgeInsets.symmetric(
            vertical: 12.0,
            horizontal: 16,
          ),
          formKey: formKey,
          gap: 16,
          children: [
            Text(
              context.l10n.signUp,
              style: TextStyle(
                fontSize: 32,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            Text(
              context.l10n.otpMessageBody(_optLength, phone),
              style: textTheme.bodyLarge!.copyWith(
                color: colorScheme.onBackground,
              ),
            ),
            OtpFormField(
              controller: otpController,
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) {
                  return;
                }

                await checkOtpState(
                  RegisterRepository2.instance.verify(
                    VerifyRequest(
                      phone: PhoneNumber.toCountryIraq(phone),
                      otp: otpController.text,
                    ),
                  ),
                );

                if (!context.mounted) return;

                checkOtpState.value.whenOrNull(
                  data: (data) async {},
                  error: (error, stackTrace) => castDioException(
                    error: error,
                    stackTrace: stackTrace,
                    apiError: (response) {
                      showErrorMessage(
                        context: context,
                        message: response.userMessage,
                      );
                    },
                    orElse: () {
                      showErrorMessage(
                        context: context,
                        message: context.l10n.otpIsNotValid,
                      );
                    },
                  ),
                );
              },
              child: Text(context.l10n.verify),
            ),
            Center(
              child: OtpCountDownButton(
                controller: otpCountDownController,
                onRestartPressed: resendOtpState.value.isLoading
                    ? null
                    : () async {
                        await resendOtpState(
                          RegisterRepository2.instance.resendOtp(
                            phone: PhoneNumber.toCountryIraq(phone),
                          ),
                        );
                        if (!context.mounted) return;

                        otpController.clear();
                      },
              ),
            ),
            if (resendOtpState.value.isLoading || checkOtpState.value.isLoading)
              const LinearProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

class OtpFormField extends StatelessWidget {
  const OtpFormField({
    super.key,
    required this.controller,
    this.onChanged,
  });
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value!.length != _optLength) {
          return context.l10n.otpIsNotValid;
        }
        return null;
      },
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp("[a-zA-Z0-9]")),
      ],
      decoration: const InputDecoration(),
      onChanged: onChanged,
    );
  }
}

class OtpCountDownButton extends StatelessWidget {
  const OtpCountDownButton({
    super.key,
    required this.controller,
    required this.onRestartPressed,
  });

  final CountDownController controller;
  final VoidCallback? onRestartPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, child) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: value.map(
            inProgress: (value) {
              return TextButton(
                onPressed: null,
                child: Text(
                  l10n.otpPageCountDown(value.duration.format(l10n.localeName)),
                ),
              );
            },
            finished: (value) {
              return TextButton.icon(
                onPressed: onRestartPressed == null
                    ? null
                    : () {
                        controller.restart();
                        onRestartPressed!.call();
                      },
                icon: Text(
                  l10n.otpPageDidNotGetCode,
                  style: TextStyle(
                    color: colorScheme.onBackground,
                  ),
                ),
                label: Text(
                  l10n.otpPageResendCode,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
