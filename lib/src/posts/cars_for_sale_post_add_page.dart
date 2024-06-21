import "dart:math";

import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/posts/post_repository.dart';
import "package:faker/faker.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:image_picker/image_picker.dart";

import "post_fields.dart";
import "post_validation.dart";

@RoutePage()
class CarForSalePostAddPage extends HookConsumerWidget {
  const CarForSalePostAddPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot();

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

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
        spacing: 12,
        padding: const EdgeInsets.all(12),
        children: [
          Text(
            context.l10n.carsForSale,
            style: TextStyle(
              fontSize: 25,
              color: colorScheme.secondary,
            ),
          ),
          CarPostDescriptionFormField(description),
          CarPostPriceFormField(price),
          PhoneNumberFormField(
            controller: phone,
            optional: false,
          ),
          CarPostAddressFormField(address),
          Text(
            context.l10n.carDetails,
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.secondary,
            ),
          ),
          CarBrandPicker(
            optional: false,
            value: brand.value,
            onChanged: brand.update,
          ),
          CarModelsPicker(
            optional: false,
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
              EnglishNumbersOnlyInputFormatter(),
            ],
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: context.l10n.distanceKm,
              prefixIcon: const Icon(Icons.social_distance),
            ),
          ),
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
                      images: images.value,
                      phoneNumber: PhoneNumber.toDialIraq(phone.text),
                      address: address.text,
                    );

                    await state(
                      ref.read(postsRepositoryProvider).addCarPost(body),
                    );

                    state.value.whenOrNull(
                      data: (data) {
                        showSuccessMessage(
                          context: context,
                          message: context.l10n.postAddedSuccessfully,
                        );
                        context.router.replaceForced(const MainRoute());
                      },
                      error: (error, stackTrace) => castDioException(
                        error: error,
                        stackTrace: stackTrace,
                        apiError: (response) {
                          showErrorMessage(
                            context: context,
                            message: response.userMessage,
                          );
                        },
                        orElse: () => showErrorMessage(
                          context: context,
                          message: context.l10n.defaultErrorMessage,
                        ),
                      ),
                    );
                  },
            child: state.value.isLoading
                ? const ButtonLoading()
                : Text(context.l10n.post),
          ),
        ],
      ),
    );
  }
}
