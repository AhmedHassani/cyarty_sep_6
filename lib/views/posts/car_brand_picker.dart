import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/repository/brand_repository.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "car_brand_picker.g.dart";

@riverpod
Future<List<BrandModel>> getAllBrands(GetAllBrandsRef ref) {
  return BrandRepository.instance.getAll();
}

class CarBrandPicker extends HookConsumerWidget {
  const CarBrandPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final BrandModel? value;
  final ValueChanged<BrandModel?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getAllBrandsProvider;
    final state = ref.watch(provider);
    return state.when(
      data: (data) {
        return DropdownSearch<BrandModel>(
          items: data,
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
      },
      error: (error, stackTrace) {
        return ColumnPadded(
          children: [
            Text(error.toString()),
            TextButton.icon(
              onPressed: () => ref.refresh(provider),
              icon: const Icon(Icons.refresh),
              label: Text(context.l10n.refresh),
            ),
          ],
        );
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
