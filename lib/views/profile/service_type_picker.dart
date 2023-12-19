import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/responses/service_type_model.dart';
import "package:cyarty/repository/service_type_repository.dart";
import "package:cyarty/widgets/drop_down.dart";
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
        return AppDropdown(
          items: data,
          hintText: context.l10n.selectServiceType,
          onChanged: onChanged,
          itemAsString: (item) => item.name,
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
