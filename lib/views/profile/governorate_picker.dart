import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/responses/governorate_details_model.dart';
import "package:cyarty/repository/governorate_repository.dart";
import "package:cyarty/widgets/drop_down.dart";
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
        return AppDropdown<GovernorateDetailsModel>(
          items: data,
          hintText: context.l10n.governorate,
          itemAsString: (item) => item.name,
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
