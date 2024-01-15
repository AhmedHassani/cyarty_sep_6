import "package:cyarty/common_lib.dart";
import 'package:cyarty/widgets/formatters.dart';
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
    final obscure = useState(true);

    return ValueListenableBuilder(
      valueListenable: mainPasswordController ?? controller,
      builder: (context, value, child) {
        return TextFormField(
          obscureText: obscure.value,
          controller: controller,
          textDirection: TextDirection.ltr,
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
          decoration: InputDecoration(
            errorText: errorText,
            labelText: labelText ?? context.l10n.password,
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

class PhoneIQLocalFormField extends StatelessWidget {
  const PhoneIQLocalFormField({
    super.key,
    required this.controller,
    this.errorText,
    this.readOnly = false,
    required this.optional,
  });

  final TextEditingController controller;
  final String? errorText;
  final bool readOnly;
  final bool optional;

  @override
  Widget build(BuildContext context) {
    final daliPart = Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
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
    );

    final textDirection = Directionality.of(context);

    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      textDirection: TextDirection.ltr,
      keyboardType: TextInputType.phone,
      validator: context.validator(optional: optional).phoneNumberIQ().build(),
      inputFormatters: const [EnglishNumbersInputFormatter()],
      decoration: InputDecoration(
        errorText: errorText,
        labelText: context.l10n.phoneNumber,
        prefixIcon: textDirection == TextDirection.ltr ? daliPart : null,
        suffixIcon: textDirection == TextDirection.rtl ? daliPart : null,
      ),
    );
  }
}
