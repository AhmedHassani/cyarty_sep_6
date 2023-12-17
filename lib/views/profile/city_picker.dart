import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:dropdown_search/dropdown_search.dart";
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
    return DropdownSearch<GovernorateDetailsCityModel>(
      items: data,
      dropdownBuilder: (context, selectedItem) {
        return Text(
          selectedItem?.name ?? context.l10n.city,
          style: const TextStyle(color: Colors.grey),
        );
      },
      itemAsString: (item) => item.name,
      onChanged: onChanged,
      selectedItem: data.isEmpty && value == null ? null : value,
      dropdownDecoratorProps: DropDownDecoratorProps(
        baseStyle: const TextStyle(color: Colors.grey),
        dropdownSearchDecoration: InputDecoration(
          hintText: context.l10n.city,
          alignLabelWithHint: true,
          filled: true,
          fillColor: Colors.white,
          border: outline,
          enabledBorder: outline,
          errorBorder: outline,
          focusedBorder: outline,
          disabledBorder: outline,
        ),
      ),
      popupProps: const PopupProps.bottomSheet(
        showSearchBox: true,
        bottomSheetProps: BottomSheetProps(
          elevation: 16,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}
