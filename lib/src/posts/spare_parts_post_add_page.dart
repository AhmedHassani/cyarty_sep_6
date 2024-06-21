import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/posts/post_repository.dart';
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:image_picker/image_picker.dart";

import "post_fields.dart";
import "post_validation.dart";

@RoutePage()
class SparePartsPostAddPage extends HookConsumerWidget {
  const SparePartsPostAddPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final state = useAsyncSnapshot();
    final formKey = useFormKey();

    final description = useTextEditingController();
    final address = useTextEditingController();
    final phone = useTextEditingController();
    final price = useTextEditingController();
    final sparePartsType = useState(SparePartsType.newPart);
    final brand = useState<BrandModel?>(null);
    final model = useState<CarModelsModel?>(null);
    final yearFrom = useState(DateTime.now());
    final toYear = useState(DateTime.now());
    final images = useState(<XFile>[]);

    return Scaffold(
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: FormBody(
        formKey: formKey,
        padding: const EdgeInsets.all(16.0),
        spacing: 16,
        children: [
          Text(
            l10n.spareParts,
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
            l10n.spareItemDetails,
            style: TextStyle(
              fontSize: 14,
              color: colorScheme.secondary,
            ),
          ),
          CarSparePartsTypePicker(
            value: sparePartsType.value,
            onChanged: sparePartsType.maybeUpdate,
          ),
          CarBrandPicker(
            value: brand.value,
            onChanged: brand.update,
            optional: false,
          ),
          CarModelsPicker(
            data: brand.value?.models ?? [],
            value: model.value,
            onChanged: model.update,
            optional: false,
          ),
          CarPostAddressFormField(address),
          RowSeparated(
            separatorBuilder: (_) => const Gap(16),
            children: [
              Expanded(
                child: CarPostYearPicker(
                  yearFrom,
                  labelText: l10n.yearFrom,
                ),
              ),
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: yearFrom,
                  builder: (context, value, child) {
                    return CarPostYearPicker(
                      toYear,
                      min: value.year,
                      labelText: l10n.yearTo,
                    );
                  },
                ),
              ),
            ],
          ),
          ImagesPicker(
            controller: images,
            min: PostValidation.minImages,
            max: PostValidation.maxImages,
          ),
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
                images: images.value,
                address: address.text,
                status: sparePartsType.value,
                phoneNumber: PhoneNumber.toDialIraq(phone.text),
              );

              await state(ref.read(postsRepositoryProvider).addCarPost(body));

              state.value.whenOrNull(
                data: (data) {
                  showSuccessMessage(
                    context: context,
                    message: l10n.postAddedSuccessfully,
                  );
                  context.router.replaceForced(const MainRoute());
                },
                error: (error, stackTrace) {
                  return castDioException(
                    error: error,
                    stackTrace: stackTrace,
                    apiError: (response) {
                      showErrorMessage(
                        context: context,
                        message: response.userMessage,
                      );
                    },
                    orElse: () {
                      showErrorMessage(
                        context: context,
                        message: l10n.defaultErrorMessage,
                      );
                    },
                  );
                },
              );
            },
            child: Text(l10n.post),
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
  final ValueChanged<SparePartsType?> onChanged;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppDropdown<SparePartsType>(
      items: SparePartsType.values,
      value: value,
      labelText: l10n.itemStatus,
      itemAsString: (item) => item.localize(l10n),
      onChanged: onChanged,
    );
  }
}
