import "package:cyarty/common_lib.dart";
import "package:cyarty/src/authentication/login_page.dart";
import "package:cyarty/src/profile/double_back_to_exit.dart";
import "package:cyarty/vendor_authentication_provider.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:image_picker/image_picker.dart";

import "profile.dart";
import "update_profile_response.dart";

@RoutePage()
class VendorCompleteProfilePage extends HookConsumerWidget {
  const VendorCompleteProfilePage({
    super.key,
    required this.authentication,
  });

  final LoginResponse authentication;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final state = useAsyncState<UpdateProfileResponse>();

    final formKey = useFormKey();
    final fullName = useTextEditingController(
      text: authentication.name,
    );
    final phone = useTextEditingController(
      text: PhoneNumber.fromLocalIraq(authentication.phone),
    );
    final description = useTextEditingController();
    final address = useTextEditingController();
    final cities = useState(<GovernorateDetailsCityModel>[]);
    final governorateId = useState<ID?>(null);
    final cityId = useState<ID?>(null);
    final serviceName = useTextEditingController();
    final serviceType = useState<ID?>(null);
    final images = useState(<XFile>[]);

    return DoubleBackToExit(
      child: Scaffold(
        body: SafeArea(
          child: FormBody(
            formKey: formKey,
            spacing: 16,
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
              FullNameTextField(
                controller: fullName,
              ),
              PhoneIQLocalFormField(
                controller: phone,
                readOnly: true,
                optional: false,
              ),
              ServiceTypePicker(
                optional: false,
                value: serviceType.value,
                onChanged: serviceType.update,
              ),
              TextFormField(
                controller: serviceName,
                validator: context.validator(optional: false).build(),
                decoration: InputDecoration(
                  labelText: l10n.serviceName,
                  prefixIcon: const Icon(Iconsax.category_2),
                ),
              ),
              GovernoratePicker(
                optional: false,
                value: governorateId.value,
                onChanged: (value) {
                  governorateId.update(value?.id);
                  cities.value = value?.cities ?? [];
                },
              ),
              CityPicker(
                governorateId: governorateId.value,
                value: cityId.value,
                onChanged: cityId.update,
              ),
              TextFormField(
                controller: address,
                validator:
                    context.validator(optional: false).maxLength(255).build(),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Iconsax.location),
                  labelText: l10n.address,
                ),
              ),
              TextFormField(
                controller: description,
                validator:
                    context.validator(optional: false).maxLength(255).build(),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Iconsax.user_octagon),
                  labelText: l10n.description,
                ),
              ),
              FilledButton(
                onPressed: state.value.isLoading
                    ? null
                    : () async {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        final body = ProfileUpdateRequest.vendor(
                          name: fullName.text,
                          serviceName: serviceName.text,
                          serviceGovernorateId: governorateId.value!,
                          serviceCityId: cityId.value!,
                          serviceTypeId: serviceType.value!,
                          serviceAddress: address.text,
                          serviceDescription: description.text,
                          servicePhone: PhoneNumber.toDialIraq(phone.text),
                          serviceImages: images.value,
                        );
                        await state(
                          ref
                              .read(profileRepositoryProvider)
                              .updateCompleteVenderProfile(
                                id: authentication.id,
                                token: authentication.token,
                                body: body,
                              ),
                        );

                        state.value.whenOrNull(
                          data: (data) async {
                            await ref
                                .read(vendorAuthenticationProvider.notifier)
                                .clear();

                            await login(
                              ref: ref,
                              data: authentication.copyWith(
                                name: data.name,
                                phone: data.phone,
                                serviceType: data.serviceType,
                                service: data.service,
                              ),
                            );

                            showSuccessMessage(
                              context: context,
                              message: l10n.profileUpdatedSuccessfully,
                            );

                            context.router.replaceForced(
                              const MainRoute(),
                            );
                          },
                          error: (error, stackTrace) {
                            castDioException(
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
                            );
                          },
                        );
                      },
                child: state.value.isLoading
                    ? const ButtonLoading()
                    : Text(l10n.updateProfile),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FullNameTextField extends StatelessWidget {
  final TextEditingController controller;

  const FullNameTextField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: context.validator(optional: false).minLength(2).build(),
      decoration: InputDecoration(
        labelText: context.l10n.fullName,
        prefixIcon: const Icon(Iconsax.user),
      ),
    );
  }
}
