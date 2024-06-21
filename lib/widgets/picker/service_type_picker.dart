import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/service/service_type_repository.dart';
import 'package:cyarty/list.dart';
import "package:cyarty/widgets/flex_separated.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part "service_type_picker.g.dart";

@riverpod
Future<List<ServiceTypeModel>> getAllServiceType(GetAllServiceTypeRef ref) {
  return ref.read(serviceTypeRepositoryProvider).getAll();
}

class ServiceTypePicker extends ConsumerWidget {
  const ServiceTypePicker({
    super.key,
    required this.optional,
    required this.value,
    required this.onChanged,
  });

  final bool optional;
  final ID? value;
  final ValueChanged<ID?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getAllServiceTypeProvider;
    final state = ref.watch(provider);

    return state.when(
      data: (data) {
        return AppDropdown<ServiceTypeModel>(
          optional: optional,
          items: data,
          value: value == null
              ? null
              : data.firstWhereOrNull((element) => element.id == value),
          labelText: context.l10n.selectServiceType,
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
