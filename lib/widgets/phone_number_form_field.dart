import 'package:cyarty/common_lib.dart';

class PhoneNumberFormField extends StatelessWidget {
  const PhoneNumberFormField({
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
      inputFormatters: [
        EnglishNumbersOnlyInputFormatter(),
      ],
      decoration: InputDecoration(
        errorText: errorText,
        labelText: context.l10n.phoneNumber,
        prefixIcon: textDirection == TextDirection.ltr ? daliPart : null,
        suffixIcon: textDirection == TextDirection.rtl ? daliPart : null,
      ),
    );
  }
}
