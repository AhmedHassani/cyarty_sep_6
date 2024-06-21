import "package:cyarty/common_lib.dart";
import 'package:cyarty/count_down/otp.dart';
import "package:cyarty/src/authentication/login_page.dart";
import "package:cyarty/vendor_authentication_provider.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";

import "register_repository.dart";

const int _optLength = 6;
const Duration _otpResendDuration = Duration(minutes: 2);

@RoutePage()
class VerifyPage extends HookConsumerWidget {
  const VerifyPage({
    super.key,
    required this.phone,
  });

  final String phone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resendOtpState = useAsyncSnapshot<ResendOtpResponse>();
    final checkOtpState = useAsyncSnapshot<LoginResponse>();

    final formKey = useFormKey();

    final otpController = useTextEditingController();
    final otpCountDownController = useCountDownController(
      duration: kDebugMode ? const Duration(seconds: 5) : _otpResendDuration,
    );

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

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
      body: SafeArea(
        child: FormBody(
          padding: const EdgeInsets.symmetric(
            vertical: 12.0,
            horizontal: 16,
          ),
          formKey: formKey,
          spacing: 16,
          children: [
            InkWell(
              onTap: !kDebugMode
                  ? null
                  : () {
                      otpController.text = "123456";
                    },
              child: Text(
                context.l10n.verify,
                style: TextStyle(
                  fontSize: 32,
                  color: colorScheme.secondary,
                ),
              ),
            ),
            Text(
              context.l10n.otpMessageBody(
                _optLength,
                phone,
              ),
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

                final body = VerifyRequest(
                  phone: PhoneNumber.toDialIraq(phone),
                  otp: otpController.text,
                );

                await checkOtpState(
                  ref.read(registerRepositoryProvider).verify(body),
                );

                if (!context.mounted) return;

                checkOtpState.value.whenOrNull(
                  data: (data) async {
                    if (data.service == null && data.type == UserType.vendor) {
                      await ref
                          .read(vendorAuthenticationProvider.notifier)
                          .updateState(data);
                      context.router.replaceForced(
                        VendorCompleteProfileRoute(authentication: data),
                      );
                    } else {
                      await login(ref: ref, data: data);
                      context.router.replaceForced(const MainRoute());
                    }
                  },
                  error: (error, stackTrace) {
                    castDioException(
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
                    );
                  },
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
                          ref.read(registerRepositoryProvider).resendOtp(
                                phone: PhoneNumber.toDialIraq(phone),
                              ),
                        );

                        otpController.clear();

                        resendOtpState.value.whenOrNull(
                          data: (data) {
                            showSuccessMessage(
                              context: context,
                              message: context.l10n.otpSentSuccessfully,
                            );
                          },
                          error: (error, stackTrace) {
                            castDioException(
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
                            );
                          },
                        );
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
    this.errorText,
  });

  final TextEditingController controller;

  final ValueChanged<String>? onChanged;

  final String? errorText;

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
      inputFormatters: [EnglishNumbersOnlyInputFormatter()],
      decoration: InputDecoration(
        errorText: errorText,
        labelText: context.l10n.otp,
        prefixIcon: const Icon(Iconsax.mobile),
      ),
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
