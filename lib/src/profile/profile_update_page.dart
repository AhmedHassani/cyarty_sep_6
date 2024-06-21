import "package:cross_file/cross_file.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/src/error_page.dart";
import "package:cyarty/src/profile/profile.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part 'profile_update_page.g.dart';

@riverpod
Future<Map<String, dynamic>> getProfile(GetProfileRef ref) {
  return ref.read(profileRepositoryProvider).getProfile();
}

@RoutePage()
class ProfileUpdatePage extends HookConsumerWidget {
  const ProfileUpdatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncSnapshot<UpdateProfileResponse>();

    final authentication = ref.watch(authenticationProvider);

    if (authentication == null) return const ErrorPage();

    final formKey = useFormKey();
    final service = authentication.service;
    final fullName = useTextEditingController(
      text: authentication.name,
    );
    final phone = useTextEditingController(
      text: PhoneNumber.fromLocalIraq(authentication.phone),
    );
    final serviceName = useTextEditingController(
      text: authentication.service?.name,
    );
    final description = useTextEditingController(
      text: authentication.service?.description,
    );
    final address = useTextEditingController(
      text: authentication.service?.address,
    );
    final cities = useState(<GovernorateDetailsCityModel>[]);

    print(authentication.images);

    final governorateId = useState<ID?>(service?.governorateId);
    final cityId = useState<ID?>(service?.cityId);
    final serviceTypeId = useState<ID?>(service?.serviceTypeId);
    final images = useState(<XFile>[]);

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: const DefaultAppBar(),
      drawer: const AppDrawer(active: DrawerDestinations.profile),
      body: FormBody(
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
          Divider(thickness: 1, height: 1, color: colorScheme.outlineVariant),
          FullNameTextField(controller: fullName),
          PhoneNumberFormField(
            controller: phone,
            readOnly: true,
            optional: false,
          ),
          if (authentication.type == UserType.vendor) ...[
            ServiceTypePicker(
              optional: false,
              value: serviceTypeId.value,
              onChanged: serviceTypeId.update,
            ),
            TextFormField(
              controller: serviceName,
              validator: context.validator(optional: true).build(),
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
                print(value);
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
                  context.validator(optional: true).maxLength(1000).build(),
              decoration: InputDecoration(
                prefixIcon: const Icon(Iconsax.location),
                labelText: l10n.address,
              ),
            ),
            TextFormField(
              controller: description,
              validator:
                  context.validator(optional: true).maxLength(1000).build(),
              decoration: InputDecoration(
                prefixIcon: const Icon(Iconsax.user_octagon),
                labelText: l10n.description,
              ),
            ),
            ImagesPicker(
              controller: images,
              min: 0,
              max: 4,
            ),
          ],
          FilledButton(
            onPressed: state.value.isLoading
                ? null
                : () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    final ProfileUpdateRequest body;
                    if (authentication.type == UserType.vendor) {
                      body = ProfileUpdateRequest.vendor(
                        name: fullName.text,
                        serviceName: serviceName.text,
                        serviceGovernorateId: governorateId.value!,
                        serviceCityId: cityId.value!,
                        serviceTypeId: serviceTypeId.value!,
                        serviceAddress: address.text,
                        serviceDescription: description.text,
                        servicePhone: PhoneNumber.toDialIraq(phone.text),
                        serviceImages: images.value,
                      );
                    } else {
                      body = ProfileUpdateRequest.customer(
                        name: fullName.text,
                      );
                    }

                    await state(
                      ref.read(profileRepositoryProvider).updateProfile(body),
                    );

                    state.value.whenOrNull(
                      data: (data) {
                        ref.read(authenticationProvider.notifier).update(
                          (state) {
                            return authentication.copyWith(
                              name: data.name,
                              phone: data.phone,
                              serviceType: data.serviceType,
                              service: data.service,
                            );
                          },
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
                          apiError: (response) {
                            showErrorMessage(
                              context: context,
                              message:
                                  response.messages["error"]?.firstOrNull ??
                                      l10n.defaultErrorMessage,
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
            child: state.value.isLoading
                ? const ButtonLoading()
                : Text(l10n.updateProfile),
          ),
        ],
      ),
    );
  }
}

class ProfileImagePicker extends StatelessWidget {
  const ProfileImagePicker({
    super.key,
    required this.images,
    required this.onRemovePressed,
  });

  final List<ProfileServiceImagesModel> images;
  final VoidCallback onRemovePressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        itemCount: images.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final image = images[index];

          return AspectRatio(
            aspectRatio: 1 / 1,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26.0),
                    child: Image.network(
                      image.imageURL,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onRemovePressed,
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
