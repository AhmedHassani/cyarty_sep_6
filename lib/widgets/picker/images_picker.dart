import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:gap/gap.dart";
import "package:iconsax/iconsax.dart";
import "package:image_picker/image_picker.dart";

class ImagesPicker extends StatelessWidget {
  const ImagesPicker({
    super.key,
    required this.controller,
    required this.min,
    required this.max,
  });

  final ValueNotifier<List<XFile>> controller;
  final int min;
  final int max;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, child) {
        return FormField<List<XFile>>(
          validator: (List<XFile>? value) {
            // max
            if (value != null && value.length > max) {
              return context.l10n.maxFilesValidation(max);
            } else if ((value == null || value.isEmpty) && min > 0) {
              return context.l10n.uploadOneImageValidation;
            } else {
              return null;
            }
          },
          builder: (field) {
            update(List<XFile> value) {
              controller.value = value;
              field.didChange(value);
              field.validate();
              field.save();
            }

            final borderRadius = BorderRadius.circular(12.0);

            return ColumnSeparated(
              separatorBuilder: (_) => const Gap(16),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (value.isEmpty)
                  FilledButton.icon(
                    onPressed: () {
                      showAdaptiveImagePicker(
                        context: context,
                        onFilePicked: (image) {
                          update([...value..add(image)]);
                        },
                      );
                    },
                    icon: const Icon(Iconsax.image),
                    label: Text(context.l10n.uploadImages),
                  )
                else
                  GridView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 6,
                      childAspectRatio: 1,
                    ),
                    children: [
                      for (final image in controller.value)
                        InkWell(
                          borderRadius: borderRadius,
                          onTap: () {
                            context.router.push(ImageFileRoute(file: image));
                          },
                          child: ClipRRect(
                            borderRadius: borderRadius,
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Image.file(
                                    File(image.path),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    update([...value..remove(image)]);
                                  },
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (value.length < max)
                        InkWell(
                          borderRadius: borderRadius,
                          onTap: () {
                            showAdaptiveImagePicker(
                              context: context,
                              onFilePicked: (image) {
                                update([...value..add(image)]);
                              },
                            );
                          },
                          child: Ink(
                            decoration: BoxDecoration(
                              color: colorScheme.surface,
                              borderRadius: borderRadius,
                            ),
                            child: const Icon(Iconsax.add),
                          ),
                        ),
                    ],
                  ),
                if (field.hasError)
                  Text(
                    field.errorText ?? "",
                    style: TextStyle(
                      color: colorScheme.error,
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

@RoutePage()
class ImageFilePage extends StatelessWidget {
  const ImageFilePage({
    super.key,
    required this.file,
  });

  final XFile file;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FittedBox(
        child: InteractiveViewer(
          child: Image.file(
            File(file.path),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
