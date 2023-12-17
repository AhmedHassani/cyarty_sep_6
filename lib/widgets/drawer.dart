import "package:cyarty/common_lib.dart";
import "package:cyarty/views/login/authentication_provider.dart";
import "package:cyarty/views/login/login_page.dart";
import "package:cyarty/views/login/settings_provider.dart";
import "package:cyarty/views/my_posts/my_posts.dart";
import "package:cyarty/views/profile/edit_profile.dart";
import "package:cyarty/views/settings/settings_page.dart";
import "package:cyarty/views/tabs/tabs.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "../views/service/services.dart";

class AppDrawer extends HookConsumerWidget {
  final String active;

  const AppDrawer({
    super.key,
    required this.active,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.sizeOf(context);

    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final settings = ref.watch(settingsPreferenceProvider);

    return Drawer(
      child: Container(
        color: colorScheme.primary,
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox.square(dimension: 50),
              Row(
                children: [
                  ifAuthenticated(
                    ref: ref,
                    authenticated: (authentication) {
                      final image = authentication.images.firstOrNull;
                      if (image == null) return const SizedBox.shrink();
                      return SizedBox(
                        width: 46,
                        height: 46,
                        child: Image.network(
                          image,
                          fit: BoxFit.cover,
                        ),
                      );
                    },
                    orElse: () {
                      return Assets.images.user.image(
                        width: 46,
                        height: 46,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                  SizedBox.square(dimension: size.height * 0.02),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ifAuthenticated(
                        ref: ref,
                        authenticated: (authentication) => Text(
                          authentication.name.toUpperCase(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: size.height * 0.018,
                          ),
                        ),
                        orElse: () => const Text(""),
                      ),
                      const SizedBox.square(dimension: 3),
                      ifAuthenticated(
                        ref: ref,
                        authenticated: (authentication) {
                          if (settings.locale == const Locale("ar")) {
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
                      ifAuthenticated(
                        ref: ref,
                        authenticated: (authentication) {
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
              SizedBox.square(dimension: size.height * 0.02),
              active != DrawerDestinations.home
                  ? ListTile(
                      onTap: () {
                        Get.offAll(MainPage.new);
                      },
                      title: Text(
                        l10n.home,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.height * 0.016,
                        ),
                      ),
                    )
                  : InkWell(
                      onTap: () {
                        Get.offAll(MainPage.new);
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
                            l10n.home,
                            style: TextStyle(
                              color: secondaryColor,
                              fontSize: size.height * 0.016,
                            ),
                          ),
                        ),
                      ),
                    ),
              const SizedBox.square(dimension: 10),
              active != DrawerDestinations.services
                  ? ListTile(
                      onTap: () {
                        Get.offAll(ServicesPage.new);
                      },
                      title: Text(
                        l10n.services,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.height * 0.016,
                        ),
                      ),
                    )
                  : InkWell(
                      onTap: () {
                        Get.offAll(ServicesPage.new);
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
                            l10n.services,
                            style: TextStyle(
                              color: secondaryColor,
                              fontSize: size.height * 0.016,
                            ),
                          ),
                        ),
                      ),
                    ),
              const SizedBox.square(dimension: 10),
              active != DrawerDestinations.profile
                  ? ListTile(
                      onTap: () {
                        ifAuthenticated(
                          ref: ref,
                          authenticated: (authentication) {
                            Get.offAll(EditProfilePage.new);
                          },
                          orElse: () {},
                        );
                      },
                      title: Text(
                        l10n.profile,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.height * 0.016,
                        ),
                      ),
                    )
                  : InkWell(
                      onTap: () {
                        Get.offAll(EditProfilePage.new);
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
                            l10n.profile,
                            style: TextStyle(
                              color: secondaryColor,
                              fontSize: size.height * 0.016,
                            ),
                          ),
                        ),
                      ),
                    ),
              const SizedBox.square(dimension: 10),
              active != DrawerDestinations.myPosts
                  ? ListTile(
                      onTap: () {
                        Get.offAll(MyPosts.new);
                      },
                      title: Text(
                        l10n.myPosts,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.height * 0.016,
                        ),
                      ),
                    )
                  : InkWell(
                      onTap: () {
                        Get.offAll(MyPosts.new);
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
                            l10n.myPosts,
                            style: TextStyle(
                              color: secondaryColor,
                              fontSize: size.height * 0.016,
                            ),
                          ),
                        ),
                      ),
                    ),
              const SizedBox.square(dimension: 10),
              active != DrawerDestinations.settings
                  ? ListTile(
                      onTap: () {
                        Get.offAll(SettingsPage.new);
                      },
                      title: Text(
                        l10n.settings,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: size.height * 0.016,
                        ),
                      ),
                    )
                  : InkWell(
                      onTap: () {
                        Get.offAll(SettingsPage.new);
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
              ifAuthenticated(
                ref: ref,
                authenticated: (authentication) {
                  return InkWell(
                    onTap: () => logout(ref: ref),
                    child: Container(
                      width: 200,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colorScheme.onSecondary,
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      child: Center(
                        child: Text(
                          l10n.logout,
                          style: TextStyle(
                            color: colorScheme.secondary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                },
                orElse: () {
                  return InkWell(
                    onTap: () => Get.to(LoginPage.new),
                    child: Container(
                      width: 200,
                      height: 40,
                      decoration: BoxDecoration(
                        color: colorScheme.onSecondary,
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      child: Center(
                        child: Text(
                          l10n.signIn,
                          style: TextStyle(
                            color: colorScheme.secondary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> logout({required WidgetRef ref}) async {
    await ref.read(authenticationProvider.notifier).clear();
  }
}

abstract final class DrawerDestinations {
  static const String home = "Home";
  static const String services = "Services";
  static const String profile = "Profile";
  static const String myPosts = "My Posts";
  static const String settings = "Settings";
}
