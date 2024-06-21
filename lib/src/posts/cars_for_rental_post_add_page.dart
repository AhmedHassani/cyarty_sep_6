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
class CarsOfRentalPostAddPage extends HookConsumerWidget {
  const CarsOfRentalPostAddPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot();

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
        spacing: 12,
        padding: const EdgeInsets.all(12),
        children: [
          Text(
            context.l10n.carsRental,
            style: TextStyle(
              fontSize: 25,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          CarPostDescriptionFormField(description),
          RowSeparated(
            separatorBuilder: (_) => const Gap(16),
            children: [
              Expanded(
                flex: 2,
                child: CarPostPriceFormField(price),
              ),
              Expanded(
                child: CarPrePicker(
                  value: pre.value,
                  onChanged: pre.maybeUpdate,
                  items: CarPerUnit.values,
                ),
              ),
            ],
          ),
          PhoneNumberFormField(
            controller: phone,
            optional: false,
          ),
          CarPostAddressFormField(address),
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
            optional: false,
          ),
          CarModelsPicker(
            data: brand.value?.models ?? [],
            value: model.value,
            onChanged: model.update,
            optional: false,
          ),
          CarPostYearPicker(year),
          CarPostColorPicker(color),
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

                    final body = CarForRentalPostAddRequest(
                      content: description.text,
                      per: per.value,
                      price: int.parse(price.text),
                      brandId: brand.value!.id,
                      modelId: model.value!.id,
                      year: year.value.year,
                      color: color.text,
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
                ? const ButtonLoading()
                : Text(context.l10n.post),
          ),
        ],
      ),
    );
  }
}
