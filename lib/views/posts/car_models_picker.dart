import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/car_for_sale_controller.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:get/get.dart";

class CarModelsPicker extends StatelessWidget {
  const CarModelsPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final CarModelsModel? value;
  final ValueChanged<CarModelsModel?> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = Get.put(CarForSaleController());

    return DropdownSearch<CarModelsModel>(
      items: c.models,
      dropdownBuilder: (context, selectedItem) {
        return Text(
          selectedItem == null ? context.l10n.model : selectedItem.name,
          style: const TextStyle(color: Colors.grey),
        );
      },
      itemAsString: (item) => item.name,
      validator: (value) {
        if (value == null) {
          return context.l10n.requiredValidation;
        }
        return null;
      },
      dropdownDecoratorProps: DropDownDecoratorProps(
        baseStyle: const TextStyle(color: Colors.grey),
        dropdownSearchDecoration: InputDecoration(
          hintText: context.l10n.model,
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
