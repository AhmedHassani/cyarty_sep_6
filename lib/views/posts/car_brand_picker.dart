import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/responses/brand_model.dart';
import "package:cyarty/repository/brand_repository.dart";
import "package:cyarty/widgets/drop_down.dart";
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
        return AppDropdown<BrandModel>(
          items: data,
          itemAsString: (item) => item.name,
          hintText: context.l10n.brand,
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
