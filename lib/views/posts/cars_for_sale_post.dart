import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/car_for_sale_controller.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/views/chat/image_picker.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/posts/car_brand_picker.dart";
import "package:cyarty/views/posts/car_models_picker.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:iconsax/iconsax.dart";
import "package:image_picker/image_picker.dart";

class CarForSalePost extends HookWidget {
  const CarForSalePost({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = useFormKey();

    final description = useTextEditingController();
    final price = useTextEditingController();
    final year = useState(DateTime.now());
    final color = useTextEditingController();
    final distance = useTextEditingController();
    final images = useState(<XFile>[]);

    final brand = useState<BrandModel?>(null);
    final model = useState<CarModelsModel?>(null);

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: FormBody(
        formKey: formKey,
        gap: 12,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          TextFormField(
            controller: description,
            maxLines: 3,
            minLines: 1,
            validator: context.validator(optional: false).build(),
            decoration: InputDecoration(
              hintText: context.l10n.writeABriefDescription,
              prefixIcon: const Icon(Iconsax.info_circle),
            ),
          ),
          TextFormField(
            controller: price,
            validator: context.validator(optional: false).build(),
            decoration: InputDecoration(
              hintText: context.l10n.price,
              prefixIcon: const Icon(Iconsax.info_circle),
            ),
          ),
          Text(
            context.l10n.carDetails,
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          CarBrandPicker(
            value: brand.value,
            onChanged: brand.update,
          ),
          CarModelsPicker(
            value: model.value,
            onChanged: model.update,
          ),
          TextFormField(
            controller: TextEditingController(
              text: year.value.year.toString(),
            ),
            readOnly: true,
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) => AlertDialog(
                  title: Text(context.l10n.selectYear),
                  content: SizedBox(
                    width: 300,
                    height: 300,
                    child: YearPicker(
                      firstDate: DateTime(DateTime.now().year - 13, 1),
                      lastDate: DateTime(2100),
                      initialDate: DateTime.now(),
                      selectedDate: year.value,
                      onChanged: (value) {
                        year.value = value;
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              );
            },
            decoration: InputDecoration(
              hintText: context.l10n.year,
              prefixIcon: const Icon(Iconsax.calendar),
            ),
          ),
          TextFormField(
            controller: color,
            decoration: InputDecoration(
              hintText: context.l10n.color,
              prefixIcon: const Icon(Iconsax.color_swatch),
            ),
          ),
          TextFormField(
            controller: distance,
            validator: context.validator(optional: true).build(),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: context.l10n.distanceKm,
              prefixIcon: const Icon(Icons.social_distance),
            ),
          ),
          ImagesFormField(
            controller: images,
            min: 1,
            max: 5,
          ),
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) {
                return;
              }

              Get.put(CarForSaleController()).postData(
                context: context,
                content: description.text,
                price: int.parse(price.text),
                year: year.value.year,
                color: color.text,
                distance: int.tryParse(distance.text) ?? 0,
              );
            },
            child: Text(context.l10n.post),
          ),
        ],
      ),
    );
  }
}

class ImagesFormField extends StatelessWidget {
  const ImagesFormField({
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
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, child) {
        return FormField<List<XFile>>(
          validator: (value) {
            if (value!.length < min) {
              return context.l10n.validationMinLength(min);
            }
            return null;
          },
          builder: (field) {
            update(List<XFile> value) {
              controller.value = value;
              field.didChange(value);
              field.validate();
              field.save();
            }

            final borderRadius = BorderRadius.circular(12.0);

            return ColumnPadded(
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
                      for (final file in controller.value)
                        ClipRRect(
                          borderRadius: borderRadius,
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: Image.file(
                                  file.toFile(),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  update([...value..remove(file)]);
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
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
                              color: Theme.of(context).colorScheme.surface,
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
                      color: Theme.of(context).colorScheme.error,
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
