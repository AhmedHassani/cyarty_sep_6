import "package:cyarty/common_lib.dart";

class CarModelsPicker extends StatelessWidget {
  const CarModelsPicker({
    super.key,
    required this.data,
    required this.value,
    required this.onChanged,
  });

  final List<CarModelsModel> data;
  final CarModelsModel? value;
  final ValueChanged<CarModelsModel?> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppDropdown<CarModelsModel>(
      items: data,
      value: value,
      itemAsString: (item) => item.name,
      labelText: context.l10n.model,
      onChanged: onChanged,
    );
  }
}
