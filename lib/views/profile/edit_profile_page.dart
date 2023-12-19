import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:cyarty/model/user_type.dart";
import "package:cyarty/model/request/profile_update_request.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:cyarty/model/response/profile_model.dart";
import "package:cyarty/model/response/service_type_model.dart";
import "package:cyarty/repository/profile_repository.dart";
import "package:cyarty/views/chat/image_picker.dart";
import "package:cyarty/views/login/authentication_provider.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/posts/posts_page.dart";
import "package:cyarty/views/profile/city_picker.dart";
import "package:cyarty/views/profile/governorate_picker.dart";
import "package:cyarty/views/profile/service_type_picker.dart";

import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:quickalert/models/quickalert_type.dart";
import "package:quickalert/widgets/quickalert_dialog.dart";

class EditProfilePage extends HookConsumerWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState();
    final colorScheme = Theme.of(context).colorScheme;

    final authentication = ref.watch(authenticationProvider);
    if (authentication == null) return Container();

    final userType = authentication.type;
    final formKey = useFormKey();
    final fullName = useTextEditingController();
    final phone = useTextEditingController();
    final service = useTextEditingController();
    final description = useTextEditingController();
    final address = useTextEditingController();
    final governorate = useState<GovernorateDetailsModel?>(null);
    final city = useState<GovernorateDetailsCityModel?>(null);
    final serviceType = useState<ServiceTypeModel?>(null);

    final images = useState(<File>[]);

    update() async {
      await state(
        ProfileRepository.instance.updateProfile(
          id: authentication.id,
          body: ProfileUpdateRequest(
            name: fullName.text,
            serviceName: service.text,
            serviceGovernorateId: governorate.value!.id,
            serviceCityId: city.value!.id,
            serviceTypeId: serviceType.value!.id,
            serviceAddress: address.text,
            serviceDescription: description.text,
            servicePhone: phone.text,
            serviceImages: images.value,
          ),
        ),
      );

      state.value.whenOrNull(
        data: (data) {
          Navigator.of(context).pop();

          Navigator.of(context).pushRouteAndRemoveUntil(PostsPage.new);
        },
        error: (error, stackTrace) {
          Navigator.of(context).pop();
          castDioException(
            error: error,
            stackTrace: stackTrace,
            apiError: (response) {
              Get.snackbar(
                response.userMessage,
                response.messages["error"]!.first,
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            orElse: () {
              Get.snackbar(
                context.l10n.error,
                context.l10n.defaultErrorMessage,
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          );
        },
      );
    }

    final l10n = context.l10n;
    images.value.isEmpty
        ? FilledButton.icon(
            onPressed: () {
              const int max = 4;
              if (images.value.length >= max) {
                showErrorMessage(
                  context: context,
                  message: l10n.maxFilesValidation(max),
                );
              } else {
                showAdaptiveImagePicker(
                  context: context,
                  onFilePicked: (value) {
                    images.value = [...images.value..add(value.toFile())];
                  },
                );
              }
            },
            icon: const Icon(Iconsax.gallery),
            label: Text(l10n.uploadImages),
          )
        : ColumnPadded(
            gap: 12,
            children: [
              GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                children: [
                  for (final file in images.value)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 4,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4.0),
                        child: Image.file(
                          file,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: Icon(Iconsax.add, size: 46),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              FilledButton(
                onPressed: update,
                child: Text(l10n.updateProfile),
              ),
            ],
          );

    return Scaffold(
      appBar: const DefaultAppBar(),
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
            validator: context.validator(optional: false).maxLength(3).build(),
            decoration: InputDecoration(
              hintText: l10n.fullName,
              prefixIcon: const Icon(Iconsax.user),
            ),
          ),
          PhoneNumberFormField(controller: phone),
          if (userType != UserType.vendor) ...[
            ServiceTypePicker(
              optional: false,
              value: serviceType.value,
              onChanged: serviceType.update,
            ),
            TextFormField(
              controller: service,
              decoration: InputDecoration(
                hintText: l10n.serviceName,
                prefixIcon: const Icon(Iconsax.category_2),
              ),
              validator: context.validator(optional: true).email().build(),
            ),
            GovernoratePicker(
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
            // if (images.value.isNotEmpty)
            //   ProfileImagePicker(
            //     images: images,
            //     onRemovePressed: () {
            //       Navigator.of(context).pop();
            //       showSuccess(
            //         context: context,
            //         message: l10n.imageDeletedSuccessfully,
            //       );
            //     },
            //   ),
            FilledButton(
              onPressed: update,
              child: Text(l10n.updateProfile),
            ),
          ],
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
    final l10n = context.l10n;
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
                  onPressed: () {
                    QuickAlert.show(
                      context: context,
                      type: QuickAlertType.confirm,
                      title: l10n.image,
                      text: l10n.deleteImg,
                      confirmBtnText: l10n.yes,
                      cancelBtnText: l10n.no,
                      confirmBtnColor: Colors.green,
                      onConfirmBtnTap: onRemovePressed,
                    );
                  },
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

bool isValidEmail(String value) {
  return RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value);
}
