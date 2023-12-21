import "package:cyarty/common_lib.dart";
import "package:cyarty/widgets/picker/list.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

class CityPicker extends ConsumerWidget {
  const CityPicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.data = const [],
  });

  final List<GovernorateDetailsCityModel> data;
  final ID? value;
  final ValueChanged<ID?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppDropdown<GovernorateDetailsCityModel>(
      items: data,
      labelText: context.l10n.city,
      value: value == null
          ? null
          : data.firstWhereOrNull((element) => element.id == value),
      onChanged: (value) {
        onChanged(value?.id);
      },
      itemAsString: (item) => item.name,
    );
  }
}
