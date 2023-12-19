import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/brand_model.dart";
import "package:cyarty/model/response/car_add_request.dart";
import "package:cyarty/phone_number.dart";
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/views/chat/image_picker.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/posts/car_brand_picker.dart";
import "package:cyarty/views/posts/car_models_picker.dart";
import "package:cyarty/views/posts/cars_for_sale_post_add_page.dart";
import "package:cyarty/views/posts/images_form_field.dart";
import "package:cyarty/views/tabs/main_page.dart";
import "package:cyarty/widgets/drop_down.dart";

import "package:image_picker/image_picker.dart";

import "post_validation.dart";

class CarsOfRentalPostAddPage extends HookWidget {
  const CarsOfRentalPostAddPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = useAsyncState();

    final formKey = useFormKey();

    final description = useTextEditingController();
    final price = useTextEditingController();
    final pre = useState(CarPerUnit.otp);
    final year = useState(DateTime.now());
    final color = useTextEditingController();
    final images = useState(<XFile>[]);
    final phone = useTextEditingController();
    final address = useTextEditingController();
    final brand = useState<BrandModel?>(null);
    final per = useState(CarPerUnit.otp);
    final model = useState<CarModelsModel?>(null);

    return Scaffold(
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: FormBody(
        formKey: formKey,
        gap: 12,
        padding: const EdgeInsets.all(12),
        children: [
          CarPostDescriptionFormField(description),
          RowPadded(
            children: [
              Expanded(
                flex: 2,
                child: CarPostPriceFormField(price),
              ),
              Expanded(
                child: CarPrePicker(
                  value: pre.value,
                  onChanged: pre.updateNullable,
                ),
              ),
            ],
          ),
          Text(
            context.l10n.details,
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
          ImagesPicker(
            controller: images,
            min: PostValidation.minImages,
            max: PostValidation.maxImages,
          ),
          CarPrePicker(
            value: pre.value,
            onChanged: pre.updateNullable,
          ),
          FilledButton(
            onPressed: state.value.isLoading
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    final body = CarForRentalPostAddRequest(
                      content: description.text,
                      per: per.value,
                      price: int.parse(price.text),
                      brandId: brand.value!.id,
                      modelId: model.value!.id,
                      year: year.value.year,
                      color: color.text,
                      images: images.value.map((e) => e.toFile()).toList(),
                      phoneNumber: PhoneNumber.toCountryIraq(phone.text),
                      address: address.text,
                    );

                    await state(
                      PostsRepository2.instance.addCarPost(body),
                    );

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

class CarPrePicker extends StatelessWidget {
  const CarPrePicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final CarPerUnit value;
  final ValueChanged<CarPerUnit?> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppDropdown<CarPerUnit>(
      items: CarPerUnit.values,
      itemAsString: (item) => item.name,
      hintText: context.l10n.brand,
      onChanged: onChanged,
    );
  }
}
