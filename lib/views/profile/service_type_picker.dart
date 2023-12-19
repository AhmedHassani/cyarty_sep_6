import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/service_type_model.dart";
import "package:cyarty/repository/service_type_repository.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "service_type_picker.g.dart";

@riverpod
Future<List<ServiceTypeModel>> getAllServiceType(GetAllServiceTypeRef ref) {
  return ServiceTypeRepository.instance.getAll();
}

class ServiceTypePicker extends ConsumerWidget {
  const ServiceTypePicker({
    super.key,
    required this.optional,
    required this.value,
    required this.onChanged,
  });

  final bool optional;
  final ServiceTypeModel? value;
  final ValueChanged<ServiceTypeModel?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getAllServiceTypeProvider;
    final state = ref.watch(provider);

    return state.when(
      data: (data) {
        return DropdownSearch<ServiceTypeModel>(
          items: data,
          dropdownBuilder: (context, selectedItem) {
            return Text(
              selectedItem?.name ?? context.l10n.selectServiceType,
              style: const TextStyle(
                color: Colors.grey,
              ),
            );
          },
          validator: (value) {
            if (value == null && !optional) {
              return context.l10n.requiredValidation;
            }

            return null;
          },
          selectedItem: data.isNotEmpty ? value : null,
          itemAsString: (item) => item.name,
          onChanged: onChanged,
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: const TextStyle(color: Colors.grey),
            dropdownSearchDecoration: InputDecoration(
              hintText: context.l10n.selectServiceType,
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
