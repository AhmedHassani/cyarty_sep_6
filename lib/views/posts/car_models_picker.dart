import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/responses/brand_model.dart';
import "package:cyarty/widgets/drop_down.dart";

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
      itemAsString: (item) => item.name,
      hintText: context.l10n.model,
      onChanged: onChanged,
    );
  }
}
