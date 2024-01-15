import "package:cyarty/common_lib.dart";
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
