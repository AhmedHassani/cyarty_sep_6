import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/model/response/car_add_request.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/chat/image_picker.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/posts/car_brand_picker.dart";
import "package:cyarty/views/posts/car_models_picker.dart";
import "package:cyarty/views/posts/images_form_field.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:faker/faker.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:iconsax/iconsax.dart";
import "package:image_picker/image_picker.dart";

class CarForSalePostPage extends HookWidget {
  const CarForSalePostPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = useAsyncState();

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
      appBar: DefaultAppBar(
        actions: [
          if (kDebugMode)
            IconButton(
              onPressed: () {
                description.text = faker.lorem.sentence();
                price.text = faker.randomGenerator.integer(1000).toString();
                year.value = faker.date.dateTime(minYear: 2000, maxYear: 2023);
                color.text =
                    faker.vehicle.colorYearMakeModel().split(" ").first;
                distance.text = faker.randomGenerator.integer(1000).toString();
              },
              icon: const Icon(Icons.flutter_dash),
            ),
        ],
      ),
      body: FormBody(
        formKey: formKey,
        gap: 12,
        padding: const EdgeInsets.all(12),
        children: [
          TextFormField(
            controller: description,
            maxLines: 3,
            minLines: 1,
            validator: context.validator(optional: false).build(),
            decoration: InputDecoration(
              labelText: context.l10n.writeABriefDescription,
              prefixIcon: const Icon(Iconsax.info_circle),
            ),
          ),
          TextFormField(
            controller: price,
            validator: context.validator(optional: false).build(),
            decoration: InputDecoration(
              labelText: context.l10n.price,
              prefixIcon: const Icon(Iconsax.money),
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
            data: brand.value?.models ?? [],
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
              labelText: context.l10n.year,
              prefixIcon: const Icon(Iconsax.calendar),
            ),
          ),
          TextFormField(
            controller: color,
            decoration: InputDecoration(
              labelText: context.l10n.color,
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
              labelText: context.l10n.distanceKm,
              prefixIcon: const Icon(Icons.social_distance),
            ),
          ),
          ImagesFormField(
            controller: images,
            min: 1,
            max: 5,
          ),
          FilledButton(
            onPressed: state.value.isLoading
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    // final data = FormData.fromMap({
                    //   "type": "supply",
                    //   "content": content,
                    //   "per": "otp",
                    //   "service_type_id": 1,
                    //   "unit": "km",
                    //   "price": price,
                    //   "brand_id": brandId,
                    //   "model_id": modelId,
                    //   "year": year == 0 ? null : year,
                    //   "color": color.isEmpty ? null : color,
                    //   "year": year == 0 ? null : year,
                    //   "color": color.isEmpty ? null : color,
                    //   "distance_value": distance == 0 ? null : distance,
                    //   "distance_value": distance == 0 ? null : distance,
                    //   "images[]": files
                    //       .map(
                    //         (item) => MultipartFile.fromFileSync(
                    //           item.path,
                    //           filename: item.path.split("/").last,
                    //         ),
                    //       )
                    //       .toList(),
                    // });
                    final body = CarAddRequest(
                      type: "supply",
                      content: description.text,
                      per: CarDistanceUnit.km,
                      serviceTypeId: 1,
                      unit: CarPerUnit.otp,
                      price: int.parse(price.text),
                      brandId: brand.value!.id,
                      modelId: model.value!.id,
                      year: year.value.year,
                      color: color.text,
                      distanceValue: int.tryParse(distance.text) ?? 0,
                      images: images.value.map((e) => e.toFile()).toList(),
                    );

                    await state(PostsRepository2.instance.addCarForSale(body));

                    state.value.whenOrNull(
                      data: (data) {
                        showSuccess(
                          context: context,
                          message: context.l10n.postAddedSuccessfully,
                        );
                        Get.offAll(MainPage.new);
                      },
                      error: (error, stackTrace) {
                        return castDioException(
                          error: error,
                          stackTrace: stackTrace,
                          apiError: (response) {
                            showError(
                              context: context,
                              message: response.userMessage,
                            );
                          },
                          orElse: () {
                            showError(
                              context: context,
                              message: context.l10n.defaultErrorMessage,
                            );
                          },
                        );
                      },
                    );
                  },
            child: state.value.isLoading
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(),
                  )
                : Text(context.l10n.post),
          ),
        ],
      ),
    );
  }
}
