import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/posts/post_repository.dart';
import 'package:flutter_async_hook/flutter_async_hook.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import "package:image_picker/image_picker.dart";

import 'post_fields.dart';
import "post_validation.dart";

@RoutePage()
class WorkshopPostAddPage extends HookConsumerWidget {
  const WorkshopPostAddPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final state = useAsyncSnapshot();
    final formKey = useFormKey();
    final description = useTextEditingController();
    final phoneNumber = useTextEditingController();
    final address = useTextEditingController();
    final images = useState(<XFile>[]);

    return Scaffold(
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: FormBody(
        formKey: formKey,
        spacing: 12,
        padding: const EdgeInsets.all(12),
        children: [
          Text(
            l10n.workshops,
            style: TextStyle(
              fontSize: 25,
              color: colorScheme.secondary,
            ),
          ),
          CarPostDescriptionFormField(description),
          PhoneNumberFormField(
            controller: phoneNumber,
            optional: false,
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

                    final body = CarWorkshopsPostAddRequest(
                      content: description.text,
                      per: CarPerUnit.otp,
                      address: address.text,
                      phoneNumber: PhoneNumber.toDialIraq(phoneNumber.text),
                      images: images.value,
                    );

                    await state(
                      ref.read(postsRepositoryProvider).addCarPost(body),
                    );

                    state.value.whenOrNull(
                      data: (data) {
                        showSuccessMessage(
                          context: context,
                          message: l10n.postAddedSuccessfully,
                        );

                        context.router.replaceForced(const MainRoute());
                      },
                      error: (error, stackTrace) {
                        castDioException(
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
            child:
                state.value.isLoading ? const ButtonLoading() : Text(l10n.post),
          ),
        ],
      ),
    );
  }
}
