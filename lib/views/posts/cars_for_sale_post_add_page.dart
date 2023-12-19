import "dart:math";

import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/model/response/car_add_request.dart";
import "package:cyarty/phone_number.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/chat/image_picker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/posts/car_brand_picker.dart";
import "package:cyarty/views/posts/car_models_picker.dart";
import "package:cyarty/views/posts/images_form_field.dart";
import "package:cyarty/views/tabs/main_page.dart";
import "package:faker/faker.dart";
import "package:flutter/services.dart";

import "package:iconsax/iconsax.dart";
import "package:image_picker/image_picker.dart";

import "post_validation.dart";

class CarForSalePostAddPage extends HookWidget {
  const CarForSalePostAddPage({super.key});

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
    final phone = useTextEditingController();
    final address = useTextEditingController();
    final brand = useState<BrandModel?>(null);
    final model = useState<CarModelsModel?>(null);

    return Scaffold(
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: DefaultAppBar(
        actions: [
          if (kDebugMode)
            IconButton(
              onPressed: () {
                description.text = faker.lorem.sentence();
                price.text = faker.randomGenerator.integer(1000).toString();
                year.value = faker.date.dateTime(minYear: 2000, maxYear: 2023);
                phone.text =
                    "0770${List.generate(7, (index) => Random().nextInt(9)).join()}";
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
          CarPostDescriptionFormField(description),
          CarPostPriceFormField(price),
          PhoneNumberFormField(controller: phone),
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
          CarPostYearPicker(year),
          CarPostColorPicker(color),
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
          CarPostAddressFormField(address),
          ImagesPicker(
            controller: images,
            min: PostValidation.minImages,
            max: PostValidation.maxImages,
          ),
          FilledButton(
            onPressed: state.value.isLoading
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    final body = CarForSalePostAddRequest(
                      content: description.text,
                      per: CarPerUnit.otp,
                      unit: CarDistanceUnit.km,
                      price: int.parse(price.text),
                      brandId: brand.value!.id,
                      modelId: model.value!.id,
                      year: year.value.year,
                      color: color.text,
                      distanceValue: int.tryParse(distance.text) ?? 0,
                      images: images.value.map((e) => e.toFile()).toList(),
                      phoneNumber: PhoneNumber.toCountryIraq(phone.text),
                      address: address.text,
                    );

                    await state(PostsRepository2.instance.addCarPost(body));

                    state.value.whenOrNull(
                      data: (data) {
                        showSuccessMessage(
                          context: context,
                          message: context.l10n.postAddedSuccessfully,
                        );
                        Navigator.of(context).pushRouteAndRemoveUntil(
                          const MainPage(),
                        );
                      },
                      error: (error, stackTrace) => castDioException(
                        error: error,
                        stackTrace: stackTrace,
                        apiError: (response) => showErrorMessage(
                          context: context,
                          message: response.userMessage,
                        ),
                        orElse: () => showErrorMessage(
                          context: context,
                          message: context.l10n.defaultErrorMessage,
                        ),
                      ),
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

class CarPostColorPicker extends StatelessWidget {
  const CarPostColorPicker(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: context.l10n.color,
        prefixIcon: const Icon(Iconsax.color_swatch),
      ),
    );
  }
}

class CarPostAddressFormField extends StatelessWidget {
  const CarPostAddressFormField(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: context.validator(optional: true).build(),
      decoration: InputDecoration(
        labelText: context.l10n.address,
        prefixIcon: const Icon(Icons.location_on),
      ),
    );
  }
}

class CarPostYearPicker extends StatelessWidget {
  const CarPostYearPicker(
    this.controller, {
    super.key,
    this.labelText,
  });

  final ValueNotifier<DateTime> controller;
  final String? labelText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: TextEditingController(
        text: controller.value.year.toString(),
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
                selectedDate: controller.value,
                onChanged: (value) {
                  controller.value = value;
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        );
      },
      decoration: InputDecoration(
        labelText: labelText ?? context.l10n.year,
        prefixIcon: const Icon(Iconsax.calendar),
      ),
    );
  }
}

class CarPostDescriptionFormField extends StatelessWidget {
  const CarPostDescriptionFormField(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: 3,
      minLines: 1,
      validator: context.validator(optional: false).maxLength(1000).build(),
      decoration: InputDecoration(
        labelText: context.l10n.writeABriefDescription,
        prefixIcon: const Icon(Iconsax.info_circle),
      ),
    );
  }
}

class CarPostPriceFormField extends StatelessWidget {
  const CarPostPriceFormField(this.controller, {super.key});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: context.validator(optional: false).build(),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
      ],
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: context.l10n.price,
        prefixIcon: const Icon(Iconsax.money),
      ),
    );
  }
}
