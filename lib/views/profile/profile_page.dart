import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/profile_controller.dart";
import "package:cyarty/views/posts/images_form_field.dart";
import "package:cyarty/views/profile/city_picker.dart";
import "package:cyarty/views/profile/governorate_picker.dart";
import "package:cyarty/views/profile/service_type_picker.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:image_picker/image_picker.dart";

class ProfilePage extends HookConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = Get.find<Box>(tag: userTag);
    final userResult = users.get("user");
    final profileController = Get.put(ProfileController());
    final images = useState(<XFile>[]);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: IndexedStack(
          index: profileController.active.value,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/images/cyarty_logo.png"),

                Text(
                  "WELCOME \nTO".tr,
                  style: const TextStyle(
                    fontSize: 25,
                    color: Color(0xff004ABC),
                  ),
                ),

                Text(
                  userResult.name,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xff999999),
                  ),
                ),
                const Divider(
                  thickness: 1,
                  color: Color(0xff707070),
                ),

                // TextFormField(
                //   iconData: Iconsax.user,
                //   hint: "FULLNAME".tr,
                //   myFunction: (String? z) {
                //     if (z!.length < 4) {
                //       return "full name should not be empty".tr;
                //     }
                //     return null;
                //   },
                //   node: nameNode,
                //   textEditingController:
                //       profileController.fullNameProfileController.value,
                // ),

                // TextFormField(
                //   iconData: Iconsax.mobile,
                //   hint: "PHONE NUMBER".tr,
                //   myFunction: (String? z) {
                //     if (GetUtils.isEmail(z!)) {
                //       return "incorrect email format";
                //     }
                //     return null;
                //   },
                //   node: phoneNode,
                //   textEditingController:
                //       profileController.phoneController.value,
                // ),

                ServiceTypePicker(
                  optional: false,
                  value: null,
                  onChanged: profileController.setServiceType,
                ),

                // TextFormField(
                //   iconData: Iconsax.category_2,
                //   hint: context.l10n.serviceName,
                //   myFunction: (String? z) {
                //     if (z!.isEmpty) {
                //       return "";
                //     }
                //     return null;
                //   },
                //   node: serviceNode,
                //   textEditingController:
                //       profileController.serviceController.value,
                // ),

                GovernoratePicker(
                  value: null,
                  onChanged: (value) {},
                ),

                CityPicker(
                  value: null,
                  onChanged: (value) {},
                ),

                // TextFormField(
                //   iconData: Iconsax.location,
                //   hint: "Address".tr,
                //   myFunction: (String? z) {
                //     if (GetUtils.isEmail(z!)) {
                //       return "";
                //     }
                //     return null;
                //   },
                //   node: addressNode,
                //   textEditingController:
                //       profileController.addressController.value,
                // ),

                // TextFormField(
                //   iconData: Iconsax.user_octagon,
                //   hint: "Description".tr,
                //   myFunction: (String? z) {
                //     if (GetUtils.isEmail(z!)) {
                //       return "";
                //     }
                //     return null;
                //   },
                //   node: descriptionNode,
                //   textEditingController:
                //       profileController.descriptionController.value,
                // ),

                FilledButton(
                  onPressed: () {
                    if (profileController
                            .fullNameProfileController.value.text.length <
                        5) {
                      showError(
                        context: context,
                        message: "full name should not be empty".tr,
                      );
                    } else if (profileController
                            .phoneController.value.text.length <
                        10) {
                      showError(
                        context: context,
                        message: "phone number should be at least 10 number".tr,
                      );
                    } else if (profileController.activeServiceType.value == 0) {
                      showError(
                        context: context,
                        message: "select service type".tr,
                      );
                    } else if (profileController
                            .activeServiceGovernorate.value ==
                        0) {
                      showError(
                        context: context,
                        message: "select Governante".tr,
                      );
                    } else if (profileController.activeServiceCity.value == 0) {
                      // City
                      showError(
                        context: context,
                        message: "select City".tr,
                      );
                    } else if (profileController
                            .serviceController.value.text.length <
                        5) {
                      showError(
                        context: context,
                        message: "service_name".tr,
                      );
                    } else {
                      profileController.updateActive(
                        context,
                        profileController.active.value++,
                      );
                    }
                  },
                  child: Text(context.l10n.updateProfile),
                ),
              ],
            ),
            ImagesPicker(
              controller: images,
              min: 1,
              max: 5,
            ),
          ],
        ),
      ),
    );
  }
}
