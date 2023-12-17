import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/controller/edit_profile_controller.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:cyarty/model/response/service_type_model.dart";
import "package:cyarty/views/login/fields.dart";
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
    final images = c.profile.value.service?.images ?? [];
    final fullName = useTextEditingController();
    final phone = useTextEditingController();
    final service = useTextEditingController();
    final description = useTextEditingController();
    final address = useTextEditingController();
    final governorate = useState<GovernorateDetailsModel?>(null);
    final city = useState<GovernorateDetailsCityModel?>(null);
    final serviceType = useState<ServiceTypeModel?>(null);

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const AppDrawer(active: DrawerDestinations.profile),
      appBar: const DefaultAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: IndexedStack(
          index: c.index.value,
          children: [
            ColumnPadded(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.welcomeTo,
                  style: TextStyle(
                    fontSize: 24,
                    color: colorScheme.secondary,
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: fullName,
                  builder: (context, value, child) {
                    return Text(
                      value.text,
                      style: const TextStyle(fontSize: 16),
                    );
                  },
                ),
                Divider(
                  thickness: 1,
                  height: 1,
                  color: colorScheme.outlineVariant,
                ),
                TextFormField(
                  controller: fullName,
                  decoration: InputDecoration(
                    hintText: context.l10n.fullName,
                    prefixIcon: const Icon(Iconsax.user),
                  ),
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      return context.l10n.requiredValidation;
                    }
                    return null;
                  },
                ),
                PhoneFormField(
                  controller: phone,
                ),
                if (userType != UserType.vendor) ...[
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: colorScheme.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      context.l10n.updateProfile,
                      style: TextStyle(
                        fontSize: 14,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
                if (userType != UserType.vendor) ...[
                  ServiceTypePicker(
                    value: serviceType.value,
                    onChanged: serviceType.update,
                  ),
                  TextFormField(
                    controller: service,
                    decoration: InputDecoration(
                      hintText: context.l10n.serviceName,
                      prefixIcon: const Icon(Iconsax.category_2),
                    ),
                    validator: (value) {
                      if (value != null && isValidEmail(value)) {
                        return context.l10n.requiredValidation;
                      }

                      return null;
                    },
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
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.location),
                      hintText: context.l10n.address,
                    ),
                  ),
                  TextFormField(
                    controller: description,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Iconsax.user_octagon),
                      hintText: context.l10n.description,
                    ),
                  ),
                  if (userType == UserType.vendor)
                    if (images.isNotEmpty)
                      SizedBox(
                        height: size.height * 0.2,
                        child: ListView.builder(
                          itemCount: c.images.length,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return Container(
                              width: size.width * 0.45,
                              padding: const EdgeInsets.all(8),
                              child: Stack(
                                fit: StackFit.passthrough,
                                children: [
                                  FittedBox(
                                    fit: BoxFit.fill,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        25,
                                      ),
                                      child: Image.network(
                                        getFullImageURL(
                                          c.images[index].imagePath,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    color: Colors.black.withOpacity(0.3),
                                  ),
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: Padding(
                                      padding: const EdgeInsets.all(
                                        8.0,
                                      ),
                                      child: GestureDetector(
                                        onTap: () {
                                          QuickAlert.show(
                                            context: context,
                                            type: QuickAlertType.confirm,
                                            text: "delete_img".tr,
                                            confirmBtnText: "yes".tr,
                                            cancelBtnText: "no".tr,
                                            confirmBtnColor: Colors.green,
                                            onConfirmBtnTap: () {
                                              c.removeImage(
                                                context,
                                                c.images[index].id,
                                                index,
                                              );
                                            },
                                          );
                                        },
                                        child: const Icon(
                                          Icons.delete,
                                          size: 24,
                                          color: Colors.redAccent,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                  SizedBox(
                    width: size.width,
                    height: size.height * 0.055,
                    child: ElevatedButton(
                      style: buttonStyle,
                      onPressed: () {
                        c.updateProfile(context);
                      },
                      child: Text(
                        context.l10n.update,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            Obx(
              () {
                return c.files.isEmpty
                    ? Center(
                        child: SizedBox(
                          width: size.width * 0.8,
                          height: size.height * 0.05,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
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
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          Obx(
                            () => GridView.builder(
                              shrinkWrap: true,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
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
                                        child: GestureDetector(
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
                                              borderRadius:
                                                  BorderRadius.circular(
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
                                  borderRadius: BorderRadius.circular(15),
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
              },
            ),
          ],
        ),
      ),
    );
  }
}

bool isValidEmail(String value) {
  return RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value);
}
