import "package:cyarty/config/constant.dart";
import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:useful_hook/useful_hook.dart";

enum CategoryType {
  @JsonValue("All")
  all,
  @JsonValue("Cars For Sale")
  carsForSale,
  @JsonValue("Cars Rental")
  carsRental,
  @JsonValue("Road Assistance")
  roadAssistance,
  @JsonValue("Spare parts")
  spareParts,
  @JsonValue("Workshops")
  workshops,
}

class CategoryPicker extends StatelessWidget {
  const CategoryPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final CategoryType value;
  final ValueChanged<CategoryType> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      scrollDirection: Axis.horizontal,
      child: RowPadded(
        gap: 8,
        children: List.generate(
          CategoryType.values.length,
          (index) {
            final category = CategoryType.values[index];
            final foreground = value == category ? Colors.white : Colors.black;

            final background =
                value == category ? secondaryColor : Colors.white;

            return ActionChip(
              backgroundColor: background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: Colors.transparent),
              ),
              label: Text(
                switch (category) {
                  CategoryType.all => l10n.all,
                  CategoryType.carsForSale => l10n.carsForSale,
                  CategoryType.carsRental => l10n.carsRental,
                  CategoryType.roadAssistance => l10n.roadAssistance,
                  CategoryType.spareParts => l10n.spareParts,
                  CategoryType.workshops => l10n.workshops,
                },
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.normal,
                  color: foreground,
                ),
              ),
              onPressed: () {
                onChanged(category);
              },
            );
          },
        ),
      ),
    );
  }
}
