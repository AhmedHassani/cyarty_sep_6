import "package:cyarty/common_lib.dart";
import 'package:cyarty/list.dart';
import "package:cyarty/repository/governorate_repository.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part 'city_picker.g.dart';

@riverpod
Future<GovernorateDetailsModel?> getCities(
  GetCitiesRef ref,
  ID? governorateId,
) async {
  if (governorateId == null) return null;

  final governorate = await ref.read(governorateRepositoryProvider).getAll();

  return governorate.firstWhereOrNull((element) => element.id == governorateId);
}

class CityPicker extends ConsumerWidget {
  const CityPicker({
    super.key,
    required this.governorateId,
    required this.value,
    required this.onChanged,
  });

  final ID? governorateId;

  final ID? value;

  final ValueChanged<ID?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getCitiesProvider(governorateId);
    final state = ref.watch(provider);
    return state.when(
      data: (data) {
        final items = data?.cities ?? [];

        return AppDropdown<GovernorateDetailsCityModel>(
          items: items,
          labelText: context.l10n.city,
          value: value == null
              ? null
              : items.firstWhereOrNull((element) => element.id == value),
          onChanged: (value) {
            onChanged(value?.id);
          },
          itemAsString: (item) => item.name,
        );
      },
      error: (error, stackTrace) {
        return ColumnSeparated(
          separatorBuilder: (_) => const Gap(16),
          children: [
            Text(context.l10n.defaultErrorMessage),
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
