import "package:cyarty/common_lib.dart";
import "package:cyarty/repository/governorate_repository.dart";
import 'package:cyarty/list.dart';
import "package:cyarty/widgets/flex_separated.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "governorate_picker.g.dart";

@riverpod
Future<List<GovernorateDetailsModel>> getAllGovernorate(
  GetAllGovernorateRef ref,
) {
  return ref.read(governorateRepositoryProvider).getAll();
}

class GovernoratePicker extends ConsumerWidget {
  const GovernoratePicker({
    super.key,
    required this.value,
    required this.onChanged,
    required this.optional,
  });

  final bool optional;
  final ID? value;
  final ValueChanged<GovernorateDetailsModel?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getAllGovernorateProvider;
    final state = ref.watch(provider);
    return state.when(
      data: (data) {
        return AppDropdown<GovernorateDetailsModel>(
          items: data,
          labelText: context.l10n.governorate,
          itemAsString: (item) => item.name,
          onChanged: onChanged,
          value: value == null
              ? null
              : data.firstWhereOrNull((element) => element.id == value),
          optional: optional,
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
