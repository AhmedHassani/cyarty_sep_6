import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/auth_controller.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/views/my_posts/my_posts.dart";
import "package:cyarty/views/profile/edit_profile.dart";
import "package:cyarty/views/settings/settings_page.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "../controller/settings_controller.dart";
import "../views/service/services.dart";

class AppDrawer extends ConsumerWidget {
  final String active;

  const AppDrawer({
    super.key,
    required this.active,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initializeController = Get.find<InitializeController>();
    final authController = Get.find<AuthController>();

    final langController = Get.put(SettingsController());
    final size = MediaQuery.sizeOf(context);

    final l10n = context.l10n;

    return Container(
      color: primaryColor,
      width: size.width * 0.5,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox.square(dimension: size.height * 0.05),
            SizedBox.square(dimension: size.height * 0.02),
            LayoutBuilder(
              builder: (context, constraint) {
                return SizedBox(
                  width: constraint.maxWidth,
                  child: Row(
                    children: [
                      Obx(
                        () => initializeController.user.value.imagePath == null
                            ? SizedBox(
                                width: size.height * 0.06,
                                height: size.width * 0.12,
                                child: Image.asset(
                                  "assets/images/user.png",
                                  fit: BoxFit.cover,
                                ),
                              )
                            : SizedBox(
                                width: size.height * 0.06,
                                height: size.width * 0.12,
                                child: Image.network(
                                  initializeController.user.value.imagePath!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                      SizedBox.square(dimension: size.height * 0.02),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          runIfAuthenticated(
                            ref: ref,
                            (authentication) => Text(
                              authentication.name.toUpperCase(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: size.height * 0.018,
                              ),
                            ),
                            orElse: () => const Text(""),
                          ),
                          const SizedBox.square(dimension: 3),
                          runIfAuthenticated(
                            ref: ref,
                            (authentication) {
                              if (langController.activeLang.value == "ar") {
                                return Text(
                                  "${authentication.phone}+".substring(1),
                                  style: TextStyle(
                                    fontSize: size.height * 0.012,
                                    color: Colors.white,
                                  ),
                                );
                              } else {
                                return Text(
                                  authentication.phone,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: size.height * 0.012,
                                  ),
                                );
                              }
                            },
                            orElse: () {
                              return Text(
                                l10n.guest,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: size.height * 0.018,
                                ),
                              );
                            },
                          ),
                          const SizedBox.square(dimension: 3),
                          runIfAuthenticated(
                            ref: ref,
                            (authentication) {
                              return Text(
                                "@${authentication.type}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: size.height * 0.012,
                                ),
                              );
                            },
                            orElse: () {
                              return const Text("");
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox.square(dimension: size.height * 0.02),
            active != "Home"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => const MainPage());
                    },
                    title: Text(
                      "Home".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => const MainPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        child: Text(
                          "Home".tr,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const SizedBox.square(dimension: 10),
            active != "Services"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => const ServicesPage());
                    },
                    title: Text(
                      "Services".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => const ServicesPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Text(
                          "Services".tr,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const SizedBox.square(dimension: 10),
            active != "Profile"
                ? ListTile(
                    onTap: () {
                      runIfAuthenticated(
                        ref: ref,
                        (authentication) {
                          Get.offAll(() => const EditProfilePage());
                        },
                        orElse: () {},
                      );
                    },
                    title: Text(
                      "Profile".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => const EditProfilePage());
                      // EditProfile
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Text(
                          "Profile".tr,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const SizedBox.square(dimension: 10),
            active != "My Posts"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => const MyPosts());
                    },
                    title: Text(
                      "My Posts".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => const MyPosts());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Text(
                          "My Posts".tr,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const SizedBox.square(dimension: 10),
            active != "Settings"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => const SettingsPage());
                    },
                    title: Text(
                      "Settings".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => const SettingsPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Text(
                          l10n.settings,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                authController.logout();
              },
              child: Container(
                width: size.width * 0.5,
                height: size.height * 0.045,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: runIfAuthenticated(
                    ref: ref,
                    (authentication) {
                      return Text(
                        l10n.logout,
                        style: TextStyle(
                          color: secondaryColor,
                          fontSize: size.height * 0.016,
                        ),
                      );
                    },
                    orElse: () {
                      return Text(
                        l10n.signIn,
                        style: TextStyle(
                          color: secondaryColor,
                          fontSize: size.height * 0.016,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
