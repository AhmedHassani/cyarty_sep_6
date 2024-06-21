import "package:cyarty/common_lib.dart";
import "package:cyarty/repository/brand_repository.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "car_brand_picker.g.dart";

@riverpod
Future<List<BrandModel>> getAllBrands(GetAllBrandsRef ref) {
  return ref.read(brandRepositoryProvider).getAll();
}

class CarBrandPicker extends HookConsumerWidget {
  const CarBrandPicker({
    super.key,
    required this.optional,
    required this.value,
    required this.onChanged,
  });

  final bool optional;

  final BrandModel? value;

  final ValueChanged<BrandModel?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getAllBrandsProvider;
    final state = ref.watch(provider);

    return state.when(
      data: (data) => AppDropdown<BrandModel>(
        items: data,
        value: value,
        itemAsString: (item) => item.name,
        labelText: context.l10n.brand,
        optional: optional,
        onChanged: onChanged,
      ),
      error: (error, stackTrace) => ColumnSeparated(
        separatorBuilder: (_) => const Gap(16),
        children: [
          Text(context.l10n.defaultErrorMessage),
          TextButton.icon(
            onPressed: () => ref.refresh(provider),
            icon: const Icon(Icons.refresh),
            label: Text(context.l10n.refresh),
          ),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
