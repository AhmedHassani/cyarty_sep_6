import "package:cyarty/l10n/extension.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter/material.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:gap/gap.dart";

part "category_picker.g.dart";

@JsonEnum(
  alwaysCreate: true,
)
enum CarPostType {
  @JsonValue(1)
  forSale,
  @JsonValue(2)
  forRental,
  @JsonValue(3)
  roadAssistant,
  @JsonValue(4)
  spareParts,
  @JsonValue(5)
  workshops;

  int toJson() => _$CarPostTypeEnumMap[this]!;
}

class CarPostPicker extends StatelessWidget {
  const CarPostPicker({
    super.key,
    required this.value,
    required this.onChanged,
    required this.optional,
  });

  final bool optional;
  final CarPostType? value;
  final ValueChanged<CarPostType?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      scrollDirection: Axis.horizontal,
      child: RowSeparated(
        separatorBuilder: (_) => const Gap(8),
        children: [
          if (optional)
            _ActionChip(
              value: null,
              groupValue: value,
              onChanged: onChanged,
            ),
          for (final type in CarPostType.values)
            _ActionChip(
              value: type,
              groupValue: value,
              onChanged: onChanged,
            ),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  final CarPostType? value;
  final CarPostType? groupValue;
  final ValueChanged<CarPostType?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final background =
        value == groupValue ? colorScheme.secondary : colorScheme.surface;

    final foreground =
        value == groupValue ? colorScheme.onSecondary : colorScheme.onSurface;

    return ActionChip(
      backgroundColor: background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Colors.transparent),
      ),
      label: Text(
        switch (value) {
          CarPostType.forSale => l10n.carsForSale,
          CarPostType.forRental => l10n.carsRental,
          CarPostType.roadAssistant => l10n.roadAssistance,
          CarPostType.spareParts => l10n.spareParts,
          CarPostType.workshops => l10n.workshops,
          null => l10n.all,
        },
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.normal,
          color: foreground,
        ),
      ),
      onPressed: () => onChanged(value),
    );
  }
}
