import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/error_page.dart';
import 'package:cyarty/src/posts/my_posts.dart';
import 'package:cyarty/src/profile/profile_update_page.dart';
import 'package:cyarty/src/settings/settings_page.dart';
import "package:hooks_riverpod/hooks_riverpod.dart";

import '../src/service/services_page.dart';

class AppDrawer extends HookConsumerWidget {
  final String active;

  const AppDrawer({
    super.key,
    required this.active,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.sizeOf(context);

    final logoutState = useAsyncState();
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final authentication = ref.watch(authenticationProvider);

    return Drawer(
      child: Container(
        color: colorScheme.primary,
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox.square(dimension: 50),
              RowPadded(
                gap: 18,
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
                    notAuthenticated: () => Assets.images.user.image(
                      width: 46,
                      height: 46,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: ColumnPadded(
                      gap: 2,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (authentication == null)
                          Text(
                            l10n.guest,
                            style: TextStyle(
                              fontSize: 16,
                              color: colorScheme.onPrimary,
                            ),
                          )
                        else ...[
                          Text(
                            authentication.name.toUpperCase(),
                            style: TextStyle(
                              fontSize: 16,
                              color: colorScheme.onPrimary,
                            ),
                          ),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              authentication.phone,
                              style: TextStyle(
                                fontSize: 10,
                                color: colorScheme.onPrimary,
                              ),
                            ),
                          ),
                          Text(
                            switch (authentication.type) {
                              UserType.customer => l10n.customer,
                              UserType.vendor => l10n.serviceProvider,
                            },
                            style: TextStyle(
                              fontSize: 10,
                              color: colorScheme.onPrimary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox.square(dimension: size.height * 0.02),
              DrawerListTile(
                titleText: l10n.home,
                isSelected: active != DrawerDestinations.home,
                onTap: () {
                  Navigator.of(context).pushMainRoute();
                },
              ),
              const SizedBox.square(dimension: 10),
              DrawerListTile(
                titleText: l10n.services,
                isSelected: active != DrawerDestinations.services,
                onTap: () {
                  Navigator.of(context).pushRouteAndRemoveUntil(
                    const ServicesPage(),
                  );
                },
              ),
              const SizedBox.square(dimension: 10),
              if (authentication != null)
                DrawerListTile(
                  titleText: l10n.profile,
                  isSelected: active != DrawerDestinations.profile,
                  onTap: () {
                    ifAuthenticated(
                      ref: ref,
                      authenticated: (value) {
                        Navigator.of(context).pushRouteAndRemoveUntil(
                          const ProfileUpdatePage(),
                        );
                      },
                      notAuthenticated: () {
                        showAuthenticationDialog(context: context);
                      },
                    );
                  },
                ),
              const SizedBox.square(dimension: 10),
              DrawerListTile(
                titleText: l10n.myPosts,
                isSelected: active != DrawerDestinations.myPosts,
                onTap: () {
                  ifAuthenticated(
                    ref: ref,
                    authenticated: (value) {
                      Navigator.of(context).pushRouteAndRemoveUntil(
                        const MyPosts(),
                      );
                    },
                    notAuthenticated: () {
                      showAuthenticationDialog(context: context);
                    },
                  );
                },
              ),
              const SizedBox.square(dimension: 10),
              DrawerListTile(
                titleText: l10n.settings,
                isSelected: active != DrawerDestinations.settings,
                onTap: () {
                  Navigator.of(context).pushRouteAndRemoveUntil(
                    const SettingsPage(),
                  );
                },
              ),
              const Spacer(),
              if (authentication != null)
                InkWell(
                  onTap: () async {
                    await logoutState(logout(ref: ref));
                    logoutState.value.whenOrNull(
                      data: (data) {
                        Navigator.of(context).pushMainRoute();
                      },
                      error: (error, stackTrace) {
                        Navigator.of(context).pushRoute(const ErrorPage());
                      },
                    );
                  },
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
                )
              else
                InkWell(
                  onTap: () => Navigator.of(context).pushAuthenticationRoute(),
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
                ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> logout({required WidgetRef ref}) async {
  await ref.read(authenticationProvider.notifier).clear();
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    super.key,
    required this.titleText,
    required this.onTap,
    required this.isSelected,
  });

  final String titleText;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (isSelected) {
      return ListTile(
        onTap: onTap,
        title: Text(
          titleText,
          style: TextStyle(
            color: colorScheme.onPrimary,
            fontSize: 14,
          ),
        ),
      );
    } else {
      return InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: colorScheme.onPrimary,
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Text(
              titleText,
              style: TextStyle(
                color: colorScheme.secondary,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }
  }
}

abstract final class DrawerDestinations {
  static const String home = "Home";
  static const String services = "Services";
  static const String profile = "Profile";
  static const String myPosts = "My Posts";
  static const String settings = "Settings";
}
