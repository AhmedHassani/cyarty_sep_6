import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:useful_hook/useful_hook.dart";

class PostSearchField extends StatelessWidget {
  const PostSearchField({
    super.key,
    required this.controller,
    required this.onClearPressed,
    required this.onSearchPressed,
  });

  final TextEditingController controller;
  final VoidCallback onClearPressed;
  final VoidCallback onSearchPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      borderSide: const BorderSide(width: 0, color: Colors.transparent),
      borderRadius: BorderRadius.circular(16),
    );

    return RowPadded(
      gap: 12,
      children: [
        Expanded(
          child: SizedBox(
            height: 48,
            child: ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, child) {
                return TextFormField(
                  textAlignVertical: TextAlignVertical.center,
                  controller: controller,
                  style: TextStyle(fontSize: 12, color: colorScheme.onSurface),
                  decoration: InputDecoration(
                    hintText: context.l10n.search,
                    alignLabelWithHint: true,
                    hintStyle: TextStyle(
                      fontSize: 12,
                      color: colorScheme.onSurface,
                    ),
                    filled: true,
                    fillColor: colorScheme.surface,
                    border: border,
                    enabledBorder: border,
                    errorBorder: border,
                    focusedBorder: border,
                    disabledBorder: border,
                    prefixIcon: Icon(
                      size: 12,
                      FontAwesomeIcons.magnifyingGlass,
                      color: colorScheme.onSurface,
                    ),
                    suffixIcon: value.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: onClearPressed,
                            icon: const Icon(
                              size: 12,
                              FontAwesomeIcons.xmark,
                            ),
                          ),
                  ),
                );
              },
            ),
          ),
        ),
        InkWell(
          onTap: onSearchPressed,
          child: Container(
            width: 64,
            height: 48,
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              FontAwesomeIcons.magnifyingGlass,
              size: 12,
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
