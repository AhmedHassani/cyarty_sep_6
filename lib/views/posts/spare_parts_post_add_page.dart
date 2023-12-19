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
import "package:cyarty/views/posts/cars_for_sale_post_add_page.dart";
import "package:cyarty/views/posts/images_form_field.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:dropdown_search/dropdown_search.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:image_picker/image_picker.dart";

import "post_validation.dart";

class SparePartsPostAddPage extends HookConsumerWidget {
  const SparePartsPostAddPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState();
    final formKey = useFormKey();

    final description = useTextEditingController();
    final address = useTextEditingController();
    final phoneNumber = useTextEditingController();
    final price = useTextEditingController();
    final sparePartsType = useState(SparePartsType.newPart);
    final brand = useState<BrandModel?>(null);
    final model = useState<CarModelsModel?>(null);
    final yearFrom = useState(DateTime.now());
    final toYear = useState(DateTime.now());
    final images = useState(<XFile>[]);

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: FormBody(
        formKey: formKey,
        padding: const EdgeInsets.all(16.0),
        gap: 16,
        children: [
          CarPostDescriptionFormField(description),
          CarPostPriceFormField(price),
          Text(
            context.l10n.spareItemDetails,
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          CarSparePartsTypePicker(
            value: sparePartsType.value,
            onChanged: sparePartsType.update,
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
          CarPostAddressFormField(address),
          RowPadded(
            children: [
              Expanded(child: CarPostYearPicker(yearFrom)),
              Expanded(child: CarPostYearPicker(toYear)),
            ],
          ),
          ImagesPicker(
            controller: images,
            min: PostValidation.minImages,
            max: PostValidation.maxImages,
          ),
          PhoneNumberFormField(controller: phoneNumber),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) {
                return;
              }

              final body = CarSparePartsPostAddRequest(
                content: description.text,
                per: CarPerUnit.otp,
                price: int.parse(price.text),
                brandId: brand.value!.id,
                modelId: model.value!.id,
                toYear: toYear.value.year,
                fromYear: yearFrom.value.year,
                images: images.value.map((e) => e.toFile()).toList(),
                address: address.text,
                status: sparePartsType.value,
                phoneNumber: PhoneNumber.toCountryIraq(phoneNumber.text),
              );

              await state(PostsRepository2.instance.addCarPost(body));

              state.value.whenOrNull(
                data: (data) {
                  showSuccess(
                    context: context,
                    message: context.l10n.postAddedSuccessfully,
                  );
                  Get.offAll(MainPage.new);
                },
                error: (error, stackTrace) => castDioException(
                  error: error,
                  stackTrace: stackTrace,
                  apiError: (response) => showError(
                    context: context,
                    message: response.userMessage,
                  ),
                  orElse: () => showError(
                    context: context,
                    message: context.l10n.defaultErrorMessage,
                  ),
                ),
              );
            },
            child: Text(context.l10n.post),
          ),
        ],
      ),
    );
  }
}

class CarSparePartsTypePicker extends StatelessWidget {
  const CarSparePartsTypePicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final SparePartsType value;
  final ValueChanged<SparePartsType> onChanged;
  @override
  Widget build(BuildContext context) {
    return DropdownSearch<SparePartsType>(
      items: SparePartsType.values,
      dropdownBuilder: (context, selectedItem) {
        return Text(
          selectedItem == null
              ? context.l10n.itemStatus
              : selectedItem.localize(context.l10n),
          style: const TextStyle(color: Colors.grey),
        );
      },
      itemAsString: (item) => item.localize(context.l10n),
      onChanged: (value) => onChanged(value!),
      dropdownDecoratorProps: DropDownDecoratorProps(
        baseStyle: const TextStyle(color: Colors.grey),
        dropdownSearchDecoration: InputDecoration(
          hintText: context.l10n.itemStatus,
          alignLabelWithHint: true,
          filled: true,
          fillColor: Colors.white,
          border: outline,
          enabledBorder: outline,
          errorBorder: outline,
          focusedBorder: outline,
          disabledBorder: outline,
        ),
      ),
      popupProps: const PopupProps.bottomSheet(
        showSearchBox: true,
        bottomSheetProps: BottomSheetProps(
          elevation: 16,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}
