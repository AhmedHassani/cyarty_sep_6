import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/car_for_sale_controller.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:get/get.dart";

class CarBrandPicker extends HookWidget {
  const CarBrandPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final BrandModel? value;
  final ValueChanged<BrandModel?> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = Get.put(CarForSaleController());

    return DropdownSearch<BrandModel>(
      items: c.brands,
      dropdownBuilder: (context, selectedItem) => Text(
        selectedItem == null ? context.l10n.brand : selectedItem.name,
        style: const TextStyle(color: Colors.grey),
      ),
      validator: (value) {
        if (value == null) {
          return context.l10n.requiredValidation;
        }
        return null;
      },
      itemAsString: (item) => item.name,
      dropdownDecoratorProps: DropDownDecoratorProps(
        baseStyle: const TextStyle(color: Colors.grey),
        dropdownSearchDecoration: InputDecoration(
          hintText: context.l10n.brand,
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
      onChanged: onChanged,
    );
  }
}
