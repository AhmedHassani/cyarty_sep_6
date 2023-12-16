import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";

class PhoneFormField extends StatelessWidget {
  const PhoneFormField({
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

String toCountryPhoneNumber(String phone) {
  if (phone.startsWith("0")) {
    return phone.replaceFirst("0", "+964");
  } else if (phone.startsWith("+964")) {
    return phone;
  } else {
    return "+964$phone";
  }
}
