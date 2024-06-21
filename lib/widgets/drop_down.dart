import "package:cyarty/common_lib.dart";

class AppDropdown<T extends Object> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.items,
    required this.labelText,
    required this.onChanged,
    required this.itemAsString,
    this.optional = false,
    required this.value,
  });

  final List<T> items;

  final ValueChanged<T?> onChanged;

  final String labelText;

  final T? value;

  final String Function(T item) itemAsString;

  final bool optional;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final value = this.value;

    final controller = TextEditingController(
      text: value == null ? null : itemAsString(value),
    );

    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        enabled: items.isNotEmpty,
        label: Text(labelText),
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
      validator: (value) {
        if (!optional && this.value == null) {
          return context.l10n.requiredValidation;
        }
        return null;
      },
      readOnly: true,
      onTap: () {
        showModalBottomSheet(
          context: context,
          showDragHandle: true,
          backgroundColor: colorScheme.surface,
          builder: (context) {
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      ListTile(
                        title: Text(labelText),
                        onTap: () {
                          controller.clear();
                          onChanged(null);
                          context.router.popForced(null);
                        },
                      ),
                      for (final item in items)
                        ListTile(
                          title: Text(itemAsString(item)),
                          onTap: () {
                            controller.text = itemAsString(item);
                            onChanged(item);
                            context.router.popForced(item);
                          },
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
