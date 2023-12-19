import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:cyarty/repository/governorate_repository.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "governorate_picker.g.dart";

@riverpod
Future<List<GovernorateDetailsModel>> getAllGovernorate(
  GetAllGovernorateRef ref,
) {
  return GovernorateRepository.instance.getAll();
}

class GovernoratePicker extends ConsumerWidget {
  const GovernoratePicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final GovernorateDetailsModel? value;
  final ValueChanged<GovernorateDetailsModel?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getAllGovernorateProvider;
    final state = ref.watch(provider);
    return state.when(
      data: (data) {
        return DropdownSearch<GovernorateDetailsModel>(
          items: data,
          dropdownBuilder: (context, selectedItem) {
            return Text(
              selectedItem?.name ?? context.l10n.governorate,
              style: const TextStyle(color: Colors.grey),
            );
          },
          itemAsString: (item) => item.name,
          onChanged: onChanged,
          selectedItem: data.isNotEmpty && value != null
              ? data.firstWhere((e) => e == value)
              : null,
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: const TextStyle(color: Colors.grey),
            dropdownSearchDecoration: InputDecoration(
              hintText: context.l10n.governorate,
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
