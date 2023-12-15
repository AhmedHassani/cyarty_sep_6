import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/auth_controller.dart';
import 'package:cyarty/controller/initialize_controller.dart';
import 'package:cyarty/views/my_posts/my_posts.dart';
import 'package:cyarty/views/profile/edit_profile.dart';
import 'package:cyarty/views/settings/settings.dart';
import 'package:cyarty/views/tabs/tabs.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../config/functions.dart';
import '../../controller/settings_controller.dart';
import '../../database/user.dart';
import '../service/services.dart';

class CustomDrawer extends StatelessWidget {
  final String active;

  CustomDrawer({super.key, required this.active});

  InitializeController initializeController = Get.find<InitializeController>();
  AuthController authController = Get.find<AuthController>();
  Box users = Get.find<Box>(tag: userPrefKey);

  SettingsController langController = Get.put(SettingsController());
  final Box tokenBox = Get.find<Box>(tag: tokenPrefKey);

  fetchUser() async {}

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    UserResult? userResult = users.get('user');
    return Container(
      color: const Color(0xff252B32),
      width: size.width * 0.5,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(size.height * 0.05),
            Gap(size.height * 0.02),
            LayoutBuilder(builder: (context, constraint) {
              return SizedBox(
                width: constraint.maxWidth,
                child: Row(
                  children: [
                    Obx(
                      () => initializeController.user.value.image_path == null
                          ? SizedBox(
                              width: size.height * 0.06,
                              height: size.width * 0.12,
                              child: Image.asset(
                                'assets/images/user.png',
                                fit: BoxFit.cover,
                              ),
                            )
                          : SizedBox(
                              width: size.height * 0.06,
                              height: size.width * 0.12,
                              child: Image.network(
                                initializeController.user.value.image_path!,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                    Gap(size.height * 0.02),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        tokenBox.get(tokenPrefKey, defaultValue: null) == null
                            ? const Text('')
                            : Text(
                                userResult!.name.toUpperCase(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: size.height * 0.018,
                                ),
                              ),
                        const Gap(3),
                        tokenBox.get(tokenPrefKey, defaultValue: null) == null
                            ? Text(
                                'Guest'.tr,
                                // userResult.name.toUpperCase(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: size.height * 0.018,
                                ),
                              )
                            :
                            // ignore: unrelated_type_equality_checks
                            langController.active_lang == 'ar'
                                ? Text(
                                    '${userResult!.phone}+'.substring(1),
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
                        const Gap(3),
                        tokenBox.get(tokenPrefKey, defaultValue: null) == null
                            ? const Text('')
                            : Text(
                                '@${userResult!.type}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: size.height * 0.012,
                                ),
                              ),
                      ],
                    )
                  ],
                ),
              );
            }),
            Gap(size.height * 0.02),
            active != "Home"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => const TapsPage());
                    },
                    title: Text(
                      'Home'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => const TapsPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 4),
                        child: Text(
                          'Home'.tr,
                          style: TextStyle(
                            color: const Color(0xff004ABC),
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const Gap(10),
            active != "Services"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => ServicesPage());
                    },
                    title: Text(
                      'Services'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => ServicesPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        child: Text(
                          'Services'.tr,
                          style: TextStyle(
                            color: const Color(0xff004ABC),
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const Gap(10),
            active != "Profile"
                ? ListTile(
                    onTap: () {
                      tokenBox.get(tokenPrefKey, defaultValue: null) == null
                          ? showDialogUser()
                          : Get.offAll(() => EditProfile());
                    },
                    title: Text(
                      'Profile'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => EditProfile());
                      // EditProfile
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        child: Text(
                          'Profile'.tr,
                          style: TextStyle(
                            color: const Color(0xff004ABC),
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const Gap(10),
            active != "My Posts"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => const MyPosts());
                    },
                    title: Text(
                      'My Posts'.tr,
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
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        child: Text(
                          'My Posts'.tr,
                          style: TextStyle(
                            color: const Color(0xff004ABC),
                            fontSize: size.height * 0.016,
                          ),
                        ),
                      ),
                    ),
                  ),
            const Gap(10),
            active != "Settings"
                ? ListTile(
                    onTap: () {
                      Get.offAll(() => SettingsPage());
                    },
                    title: Text(
                      'Settings'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: size.height * 0.016,
                      ),
                    ),
                  )
                : GestureDetector(
                    onTap: () {
                      Get.offAll(() => SettingsPage());
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        child: Text(
                          'Settings'.tr,
                          style: TextStyle(
                            color: const Color(0xff004ABC),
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
                  child: tokenBox.get(tokenPrefKey, defaultValue: null) == null
                      ? Text(
                          'SIGN IN'.tr,
                          style: TextStyle(
                            color: const Color(0xff004ABC),
                            fontSize: size.height * 0.016,
                          ),
                        )
                      : Text(
                          'LOGOUT'.tr,
                          style: TextStyle(
                            color: const Color(0xff004ABC),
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
