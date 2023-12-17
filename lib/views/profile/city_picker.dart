import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:dropdown_search/dropdown_search.dart";

class CityPicker extends StatelessWidget {
  const CityPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final GovernorateDetailsCityModel? value;
  final ValueChanged<GovernorateDetailsCityModel?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container();
    // return DropdownSearch<GovernorateDetailsCityModel>(
    //   items: c.governorates,
    //   dropdownBuilder: (context, selectedItem) {
    //     return Text(
    //       selectedItem?.name ?? context.l10n.city,
    //       style: const TextStyle(color: Colors.grey),
    //     );
    //   },
    //   itemAsString: (item) => item.name,
    //   onChanged: c.setCity,
    //   selectedItem:
    //       c.governorates.isNotEmpty && c.activeServiceGovernorate.value != 0
    //           ? c.governorates
    //               .where(
    //                 (p0) => p0.id == c.activeServiceGovernorate.value,
    //               )
    //               .first
    //           : null,
    //   dropdownDecoratorProps: DropDownDecoratorProps(
    //     baseStyle: const TextStyle(color: Colors.grey),
    //     dropdownSearchDecoration: InputDecoration(
    //       hintText: context.l10n.city,
    //       alignLabelWithHint: true,
    //       filled: true,
    //       fillColor: Colors.white,
    //       border: outline,
    //       enabledBorder: outline,
    //       errorBorder: outline,
    //       focusedBorder: outline,
    //       disabledBorder: outline,
    //     ),
    //   ),
    //   popupProps: const PopupProps.bottomSheet(
    //     showSearchBox: true,
    //     bottomSheetProps: BottomSheetProps(
    //       elevation: 16,
    //       backgroundColor: Colors.white,
    //     ),
    //   ),
    // );
  }
}
