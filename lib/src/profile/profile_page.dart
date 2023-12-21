import "package:cyarty/common_lib.dart";
import "package:cyarty/src/error_page.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:iconsax/iconsax.dart";
import "package:image_picker/image_picker.dart";

class ProfilePage extends HookConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = useState(<XFile>[]);

    final authentication = ref.watch(authenticationProvider);
    if (authentication == null) return const ErrorPage();

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final fullName = useTextEditingController();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.welcomeTo,
              style: TextStyle(
                fontSize: 25,
                color: colorScheme.secondary,
              ),
            ),
            Text(
              authentication.name,
              style: TextStyle(
                fontSize: 16,
                color: colorScheme.surfaceVariant,
              ),
            ),

            const Divider(thickness: 1),

            TextFormField(
              controller: fullName,
              validator:
                  context.validator(optional: false).maxLength(3).build(),
              decoration: InputDecoration(
                hintText: l10n.fullName,
                prefixIcon: const Icon(Iconsax.user),
              ),
            ),

            // iconData: Iconsax.user,
            // hint: "FULLNAME".tr,
            // myFunction: (String? z) {
            //   if (z!.length < 4) {
            //     return "full name should not be empty".tr;
            //   }
            //   return null;
            // },
            // node: nameNode,
            // textEditingController:
            //     profileController.fullNameProfileController.value,

            TextFormField(),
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
              onChanged: (value) {},
            ),

            TextFormField(),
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

            TextFormField(),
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

            TextFormField(),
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
              onPressed: () {},
              child: Text(context.l10n.updateProfile),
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
