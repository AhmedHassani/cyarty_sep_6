import "package:cyarty/config/constant.dart";
import "package:cyarty/l10n/extension.dart";
import "package:flutter/material.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:useful_hook/useful_hook.dart";

enum PostsCategory {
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

class PostsCategoryPicker extends StatelessWidget {
  const PostsCategoryPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final PostsCategory value;
  final ValueChanged<PostsCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      scrollDirection: Axis.horizontal,
      child: RowPadded(
        gap: 8,
        children: List.generate(
          PostsCategory.values.length,
          (index) {
            final category = PostsCategory.values[index];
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
                  PostsCategory.all => l10n.all,
                  PostsCategory.carsForSale => l10n.carsForSale,
                  PostsCategory.carsRental => l10n.carsRental,
                  PostsCategory.roadAssistance => l10n.roadAssistance,
                  PostsCategory.spareParts => l10n.spareParts,
                  PostsCategory.workshops => l10n.workshops,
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
