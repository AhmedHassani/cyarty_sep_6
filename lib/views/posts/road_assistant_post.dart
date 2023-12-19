import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/responses/car_add_request.dart';
import "package:cyarty/repository/post_repository.dart";
import "package:cyarty/widgets/image_picker.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/posts/cars_for_sale_post_add_page.dart";
import "package:cyarty/views/posts/images_form_field.dart";
import "package:cyarty/views/tabs/main_page.dart";

import "package:image_picker/image_picker.dart";

import "post_validation.dart";

class RoadAssistant extends HookWidget {
  const RoadAssistant({super.key});

  @override
  Widget build(BuildContext context) {
    final state = useAsyncState();
    final formKey = useFormKey();

    final description = useTextEditingController();
    final phoneNumber = useTextEditingController();
    final address = useTextEditingController();
    final price = useTextEditingController();
    final images = useState(<XFile>[]);

    return Scaffold(
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: FormBody(
        formKey: formKey,
        gap: 12,
        padding: const EdgeInsets.all(12),
        children: [
          CarPostDescriptionFormField(description),
          CarPostPriceFormField(price),
          PhoneNumberFormField(controller: phoneNumber),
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

                    final body = CarRoadAssistantPostAddRequest(
                      content: description.text,
                      per: CarPerUnit.otp,
                      price: int.parse(price.text),
                      address: address.text,
                      phoneNumber: phoneNumber.text,
                      images: images.value.map((e) => e.toFile()).toList(),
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
