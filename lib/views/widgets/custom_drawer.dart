import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/auth_controller.dart";
import "package:cyarty/controller/initialize_controller.dart";
import "package:cyarty/views/my_posts/my_posts.dart";
import "package:cyarty/views/posts/authentication_guard.dart";
import "package:cyarty/views/profile/edit_profile.dart";
import "package:cyarty/views/settings/settings_page.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

import "../../controller/settings_controller.dart";
import "../../database/user.dart";
import "../service/services.dart";

class CustomDrawer extends StatefulWidget {
  final String active;

  const CustomDrawer({
    super.key,
    required this.active,
  });

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  final initializeController = Get.find<InitializeController>();
  final authController = Get.find<AuthController>();
  final users = Get.find<Box>(tag: userTag);
  final langController = Get.put(SettingsController());
  final tokenBox = Get.find<Box>(tag: tokenTag);

  Future<void> fetchUser() async {}

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    UserResult? userResult = users.get("user");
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
                          tokenBox.get(tokenTag, defaultValue: null) == null
                              ? const Text("")
                              : Text(
                                  userResult!.name.toUpperCase(),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: size.height * 0.018,
                                  ),
                                ),
                          const SizedBox.square(dimension: 3),
                          tokenBox.get(tokenTag, defaultValue: null) == null
                              ? Text(
                                  "Guest".tr,
                                  // userResult.name.toUpperCase(),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: size.height * 0.018,
                                  ),
                                )
                              :
                              // ignore: unrelated_type_equality_checks
                              langController.activeLang == "ar"
                                  ? Text(
                                      "${userResult!.phone}+".substring(1),
                                      style: TextStyle(
                                        fontSize: size.height * 0.012,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      userResult!.phone,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: size.height * 0.012,
                                      ),
                                    ),
                          const SizedBox.square(dimension: 3),
                          tokenBox.get(tokenTag, defaultValue: null) == null
                              ? const Text("")
                              : Text(
                                  "@${userResult!.type}",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: size.height * 0.012,
                                  ),
                                ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox.square(dimension: size.height * 0.02),
            widget.active != "Home"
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
            widget.active != "Services"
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
            widget.active != "Profile"
                ? ListTile(
                    onTap: () {
                      runIfAuthenticated(
                        context: context,
                        () => Get.offAll(() => const EditProfilePage()),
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
            widget.active != "My Posts"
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
            widget.active != "Settings"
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
                          "Settings".tr,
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
                  child: tokenBox.get(tokenTag, defaultValue: null) == null
                      ? Text(
                          "SIGN IN".tr,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: size.height * 0.016,
                          ),
                        )
                      : Text(
                          "LOGOUT".tr,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: size.height * 0.016,
                          ),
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
