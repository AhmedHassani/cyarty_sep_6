import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:iconsax/iconsax.dart";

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

class PhoneNumberFormField extends StatelessWidget {
  const PhoneNumberFormField({
    super.key,
    required this.controller,
    this.errorText,
  });

  final TextEditingController controller;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.length < 10) {
          return context.l10n.phoneNumberShouldBeAtLeast_10Number;
        }
        return null;
      },
      style: TextStyle(
        fontSize: 16,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        errorText: errorText,
        hintText: context.l10n.phoneNumber,
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Assets.images.iraq.image(width: 30),
              const SizedBox.square(dimension: 10),
              const Text("+964"),
            ],
          ),
        ),
      ),
    );
  }
}

String toIraqCountryPhoneNumber(String phone) {
  if (phone.startsWith("0")) {
    return phone.replaceFirst("0", "+964");
  } else if (phone.startsWith("+964")) {
    return phone;
  } else {
    return "+964$phone";
  }
}
