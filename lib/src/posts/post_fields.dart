import "package:cyarty/common_lib.dart";
import "package:iconsax/iconsax.dart";

class CarPostColorPicker extends StatelessWidget {
  const CarPostColorPicker(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: context.l10n.color,
        prefixIcon: const Icon(Iconsax.color_swatch),
      ),
    );
  }
}

class CarPostAddressFormField extends StatelessWidget {
  const CarPostAddressFormField(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: context.validator(optional: true).build(),
      decoration: InputDecoration(
        labelText: context.l10n.address,
        prefixIcon: const Icon(Icons.location_on),
      ),
    );
  }
}

class CarPostYearPicker extends StatelessWidget {
  const CarPostYearPicker(
    this.controller, {
    super.key,
    this.labelText,
    this.min,
  });

  final ValueNotifier<DateTime> controller;
  final int? min;
  final String? labelText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: TextEditingController(
        text: controller.value.year.toString(),
      ),
      readOnly: true,
      decoration: InputDecoration(
        labelText: labelText ?? context.l10n.year,
        prefixIcon: const Icon(Iconsax.calendar),
      ),
      // inputFormatters: [EnglishNumbersOnlyInputFormatter()],
      onTap: () {
        showDialog(
          context: context,
          builder: (BuildContext context) => AlertDialog(
            title: Text(context.l10n.selectYear),
            content: SizedBox(
              width: 300,
              height: 300,
              child: YearPicker(
                firstDate: DateTime(DateTime.now().year - 13, 1),
                lastDate: DateTime(2100),
                selectedDate: controller.value,
                onChanged: (value) {
                  if (min != null && value.year < min!) {
                    showErrorMessage(
                      context: context,
                      message: context.l10n.yearMustBeGreaterThan(min!),
                    );
                    return;
                  }
                  controller.value = value;
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class CarPostDescriptionFormField extends StatelessWidget {
  const CarPostDescriptionFormField(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: 3,
      minLines: 1,
      validator: context.validator(optional: false).maxLength(1000).build(),
      decoration: InputDecoration(
        labelText: context.l10n.writeABriefDescription,
        prefixIcon: const Icon(Iconsax.info_circle),
      ),
    );
  }
}

class CarPostPriceFormField extends StatelessWidget {
  const CarPostPriceFormField(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: context.validator(optional: false).build(),
      inputFormatters: [
        EnglishNumbersOnlyInputFormatter(),
      ],
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: context.l10n.price,
        prefixIcon: const Icon(Iconsax.money),
        suffixIcon: const Icon(Iconsax.dollar_circle),
      ),
    );
  }
}

class CarPrePicker extends StatelessWidget {
  const CarPrePicker({
    super.key,
    required this.value,
    required this.onChanged,
    required this.items,
  });

  final List<CarPerUnit> items;
  final CarPerUnit? value;
  final ValueChanged<CarPerUnit?> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppDropdown<CarPerUnit>(
      items: items,
      value: value,
      itemAsString: (item) => item.localize(context.l10n),
      labelText: context.l10n.carPerUnit,
      onChanged: onChanged,
    );
  }
}
