import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/responses/governorate_details_model.dart';
import "package:cyarty/widgets/drop_down.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

class CityPicker extends ConsumerWidget {
  const CityPicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.data = const [],
  });

  final List<GovernorateDetailsCityModel> data;
  final GovernorateDetailsCityModel? value;
  final ValueChanged<GovernorateDetailsCityModel?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppDropdown(
      items: data,
      hintText: context.l10n.city,
      onChanged: onChanged,
      itemAsString: (item) => item.name,
    );
  }
}
