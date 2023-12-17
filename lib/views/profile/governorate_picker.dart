import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:cyarty/repository/profile_repository.dart";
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
    final state = ref.watch(getAllGovernorateProvider);
    state.when(
      data: (data) {
        return Container();
      },
      error: (error, stackTrace) {},
      loading: () {},
    );
    return Container();
    // return DropdownSearch<GovernorateDetailsModel>(
    //   items: c.governorates,
    //   dropdownBuilder: (context, selectedItem) {
    //     return Text(
    //       selectedItem?.name ?? context.l10n.governorate,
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
    //       hintText: context.l10n.governorate,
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
