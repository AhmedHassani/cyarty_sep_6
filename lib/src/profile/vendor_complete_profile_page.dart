import "package:cyarty/common_lib.dart";
import "package:cyarty/src/authentication/login_page.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:image_picker/image_picker.dart";

import "profile.dart";

class VendorCompleteProfilePage extends HookConsumerWidget {
  const VendorCompleteProfilePage({
    super.key,
    required this.authentication,
  });

  final LoginResponse authentication;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState();

    final formKey = useFormKey();
    final fullName = useTextEditingController(
      text: authentication.name,
    );
    final phone = useTextEditingController(
      text: PhoneNumber.fromLocaleIraq(authentication.phone),
    );
    final description = useTextEditingController();
    final address = useTextEditingController();
    final governorate = useState<GovernorateDetailsModel?>(null);
    final city = useState<GovernorateDetailsCityModel?>(null);
    final serviceName = useTextEditingController();
    final serviceType = useState<ServiceTypeModel?>(null);
    final images = useState(<XFile>[]);

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
      ),
      drawer: const AppDrawer(active: DrawerDestinations.profile),
      body: FormBody(
        formKey: formKey,
        gap: 16,
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 16.0,
        ),
        children: [
          Text(
            l10n.welcomeTo,
            style: TextStyle(
              fontSize: 24,
              color: colorScheme.secondary,
            ),
          ),
          ValueListenableBuilder(
            valueListenable: fullName,
            builder: (context, value, child) => Text(
              value.text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Divider(
            thickness: 1,
            height: 1,
            color: colorScheme.outlineVariant,
          ),
          TextFormField(
            controller: fullName,
            validator: context.validator(optional: false).minLength(2).build(),
            decoration: InputDecoration(
              hintText: l10n.fullName,
              prefixIcon: const Icon(Iconsax.user),
            ),
          ),
          PhoneNumberFormField(controller: phone),
          ServiceTypePicker(
            optional: false,
            value: serviceType.value,
            onChanged: serviceType.update,
          ),
          TextFormField(
            controller: serviceName,
            decoration: InputDecoration(
              hintText: l10n.serviceName,
              prefixIcon: const Icon(Iconsax.category_2),
            ),
            validator: context.validator(optional: false).build(),
          ),
          GovernoratePicker(
            optional: false,
            value: governorate.value,
            onChanged: governorate.update,
          ),
          CityPicker(
            data: governorate.value?.cities ?? [],
            value: city.value,
            onChanged: city.update,
          ),
          TextFormField(
            controller: address,
            validator:
                context.validator(optional: true).maxLength(1000).build(),
            decoration: InputDecoration(
              prefixIcon: const Icon(Iconsax.location),
              hintText: l10n.address,
            ),
          ),
          TextFormField(
            controller: description,
            validator:
                context.validator(optional: true).maxLength(1000).build(),
            decoration: InputDecoration(
              prefixIcon: const Icon(Iconsax.user_octagon),
              hintText: l10n.description,
            ),
          ),
          FilledButton(
            onPressed: state.value.isLoading
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    final body = ProfileUpdateRequest(
                      name: fullName.text,
                      serviceName: serviceName.text,
                      serviceGovernorateId: governorate.value!.id,
                      serviceCityId: city.value!.id,
                      serviceTypeId: serviceType.value!.id,
                      serviceAddress: address.text,
                      serviceDescription: description.text,
                      servicePhone: phone.text,
                      serviceImages: images.value,
                    );
                    await state(
                      ref
                          .read(profileRepositoryProvider)
                          .updateCompleteVenderProfile(
                            id: authentication.id,
                            body: body,
                            token: authentication.token,
                          ),
                    );

                    state.value.whenOrNull(
                      data: (data) {
                        login(ref: ref, data: data);
                        Navigator.of(context).pushMainRoute();
                      },
                      error: (error, stackTrace) {
                        Navigator.of(context).pop();
                        castDioException(
                          error: error,
                          stackTrace: stackTrace,
                          apiError: (response) {
                            showErrorMessage(
                              context: context,
                              message: response.messages["error"]!.first,
                            );
                          },
                          orElse: () {
                            showErrorMessage(
                              context: context,
                              message: context.l10n.defaultErrorMessage,
                            );
                          },
                        );
                      },
                    );
                  },
            child: Text(l10n.updateProfile),
          ),
        ],
      ),
    );
  }
}
