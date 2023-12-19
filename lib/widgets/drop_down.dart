import "package:cyarty/common_lib.dart";
import "package:dropdown_search/dropdown_search.dart";

class AppDropdown<T extends Object> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.items,
    required this.hintText,
    required this.onChanged,
    required this.itemAsString,
  });

  final List<T> items;
  final ValueChanged<T?> onChanged;
  final String hintText;
  final String Function(T item) itemAsString;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final inputDecorationTheme = theme.inputDecorationTheme;

    return DropdownSearch<T>(
      items: items,
      dropdownBuilder: (context, selectedItem) {
        return Text(
          selectedItem == null ? hintText : itemAsString(selectedItem),
          style: TextStyle(
            color: colorScheme.onSurfaceVariant,
          ),
        );
      },
      itemAsString: (item) => itemAsString(item),
      validator: (value) {
        if (value == null) {
          return context.l10n.requiredValidation;
        }
        return null;
      },
      dropdownDecoratorProps: DropDownDecoratorProps(
        baseStyle: TextStyle(
          color: colorScheme.onSurfaceVariant,
        ),
        dropdownSearchDecoration: InputDecoration(
          hintText: hintText,
          alignLabelWithHint: inputDecorationTheme.alignLabelWithHint,
          suffixStyle: inputDecorationTheme.suffixStyle,
          prefixStyle: inputDecorationTheme.prefixStyle,
          counterStyle: inputDecorationTheme.counterStyle,
          helperStyle: inputDecorationTheme.helperStyle,
          hintStyle: inputDecorationTheme.hintStyle,
          errorStyle: inputDecorationTheme.errorStyle,
          errorMaxLines: inputDecorationTheme.errorMaxLines,
          floatingLabelBehavior: inputDecorationTheme.floatingLabelBehavior,
          isCollapsed: inputDecorationTheme.isCollapsed,
          isDense: inputDecorationTheme.isDense,
          contentPadding: inputDecorationTheme.contentPadding,
          filled: inputDecorationTheme.filled,
          fillColor: inputDecorationTheme.fillColor,
          border: inputDecorationTheme.border,
          enabledBorder: inputDecorationTheme.enabledBorder,
          errorBorder: inputDecorationTheme.errorBorder,
          focusedBorder: inputDecorationTheme.focusedBorder,
          disabledBorder: inputDecorationTheme.disabledBorder,
        ),
      ),
      popupProps: PopupProps.bottomSheet(
        showSearchBox: true,
        bottomSheetProps: BottomSheetProps(
          elevation: 16,
          backgroundColor: colorScheme.surface,
        ),
      ),
      onChanged: onChanged,
    );
  }
}
