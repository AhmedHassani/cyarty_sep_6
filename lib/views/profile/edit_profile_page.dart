import "dart:io";

import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/controller/edit_profile_controller.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:cyarty/model/response/profile_model.dart";
import "package:cyarty/model/response/service_type_model.dart";
import "package:cyarty/views/login/fields.dart";
import "package:cyarty/views/login/form_body.dart";
import "package:cyarty/views/profile/city_picker.dart";
import "package:cyarty/views/profile/governorate_picker.dart";
import "package:cyarty/views/profile/service_type_picker.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:quickalert/models/quickalert_type.dart";
import "package:quickalert/widgets/quickalert_dialog.dart";

class EditProfilePage extends HookConsumerWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = Get.put(EditProfileController());
    final size = MediaQuery.sizeOf(context);
    final colorScheme = Theme.of(context).colorScheme;

    final userType = c.profile.value.type;
    final images = c.profile.value.service?.images ??
        [
          const ProfileServiceImagesModel(
            id: 0,
            imagePath: "",
            serviceId: 1,
          ),
        ];
    final formKey = useFormKey();
    final fullName = useTextEditingController();
    final phone = useTextEditingController();
    final service = useTextEditingController();
    final description = useTextEditingController();
    final address = useTextEditingController();
    final governorate = useState<GovernorateDetailsModel?>(null);
    final city = useState<GovernorateDetailsCityModel?>(null);
    final serviceType = useState<ServiceTypeModel?>(null);

    final files = useState(<File>[]);

    final l10n = context.l10n;
    files.value.isEmpty
        ? ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
            ),
            onPressed: () {
              showAdaptiveActionSheet(
                context: context,
                title: const Text("share Image"),
                androidBorderRadius: 30,
                actions: <BottomSheetAction>[
                  BottomSheetAction(
                    title: const Text(
                      "Gallery",
                      style: TextStyle(fontSize: 14),
                    ),
                    onPressed: (context) {
                      c.uploadImages(context);
                    },
                  ),
                  BottomSheetAction(
                    title: const Text(
                      "Take Picture",
                      style: TextStyle(fontSize: 14),
                    ),
                    onPressed: (context) {
                      c.uploadImages2(context);
                    },
                  ),
                ],
                cancelAction: CancelAction(
                  title: const Text(
                    "Cancel",
                  ),
                ), // onPressed parameter is optional by default will dismiss the ActionSheet
              );
            },
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Iconsax.gallery,
                    color: Colors.black,
                  ),
                  const SizedBox.square(
                    dimension: 15,
                  ),
                  Text(
                    "UPLOAD IMAGES".tr,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          )
        : Column(
            children: [
              Obx(
                () => GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  itemCount: c.files.length + 1,
                  itemBuilder: (BuildContext ctx, index) {
                    return index != c.files.length
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                5,
                              ),
                              child: Image.file(
                                c.files[index],
                                fit: BoxFit.fill,
                              ),
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            child: InkWell(
                              onTap: () {
                                showAdaptiveActionSheet(
                                  context: context,
                                  title: const Text(
                                    "share Image",
                                  ),
                                  androidBorderRadius: 30,
                                  actions: <BottomSheetAction>[
                                    BottomSheetAction(
                                      title: const Text(
                                        "Gallery",
                                        style: TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                      onPressed: (context) {
                                        c.uploadImages(
                                          context,
                                        );
                                      },
                                    ),
                                    BottomSheetAction(
                                      title: const Text(
                                        "Take Picture",
                                        style: TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                      onPressed: (context) {
                                        c.uploadImages2(
                                          context,
                                        );
                                      },
                                    ),
                                  ],
                                  cancelAction: CancelAction(
                                    title: const Text(
                                      "Cancel",
                                    ),
                                  ), // onPressed parameter is optional by default will dismiss the ActionSheet
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(
                                    15,
                                  ),
                                ),
                                child: const Center(
                                  child: Icon(
                                    Iconsax.add,
                                    size: 46,
                                  ),
                                ),
                              ),
                            ),
                          );
                  },
                ),
              ),
              const SizedBox.square(dimension: 20),
              SizedBox(
                width: size.width * 0.8,
                height: size.height * 0.05,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                  ),
                  onPressed: () {
                    c.updateProfileData();
                  },
                  child: Center(
                    child: Text(
                      "UPDATE PROFILE".tr,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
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
          PhoneFormField(controller: phone),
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
            if (images.isNotEmpty)
              ProfileImagePicker(
                images: images,
                onRemovePressed: () {
                  Get.back();
                  showSuccess(
                    context: context,
                    message: l10n.imageDeletedSuccessfully,
                  );
                },
              ),
            FilledButton(
              onPressed: () {
                c.updateProfile(context);
              },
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
