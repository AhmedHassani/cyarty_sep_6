import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/news/news_page.dart';
import "package:cyarty/src/profile/double_back_to_exit.dart";
import "package:cyarty/vendor_authentication_provider.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "posts/posts_page.dart";

@RoutePage()
class MainPage extends StatefulHookConsumerWidget {
  const MainPage({super.key});

  @override
  ConsumerState<MainPage> createState() => _MainPageState();
}

class _MainPageState extends ConsumerState<MainPage> {
  @override
  void initState() {
    super.initState();
    Future(() {
      final next = ref.read(vendorAuthenticationProvider);
      debugPrint("vendorAuthentication: ${next?.toJson()}");
      if (next == null) {
        debugPrint("vendorAuthentication: Not Complete Profile");
      } else {
        debugPrint("vendorAuthentication: Complete Profile");
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text(context.l10n.pleaseCompleteYourProfile),
              content: Text(context.l10n.pleaseCompleteYourProfileDescription),
              actions: [
                TextButton(
                  onPressed: context.router.pop,
                  child: Text(context.l10n.cancel),
                ),
              ],
            );
          },
        );

        context.router.pushAndPopUntil(
          VendorCompleteProfileRoute(authentication: next),
          predicate: (_) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = useState(0);

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final pages = [
      (
        needAuthentication: false,
        widget: const PostsPage(),
        icon: Icons.house,
        title: l10n.home,
      ),
      (
        needAuthentication: true,
        widget: const NewsPage(),
        icon: FontAwesomeIcons.bell,
        title: l10n.notifications,
      ),
    ];

    return DoubleBackToExit(
      child: Scaffold(
        body: pages[currentIndex.value].widget,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: FloatingActionButton(
          backgroundColor: colorScheme.secondary,
          foregroundColor: colorScheme.onSecondary,
          onPressed: () {
            checkAuthentication(
              ref: ref,
              authenticated: (authentication) {
                context.router.push(const PostAddRoute());
              },
              notAuthenticated: () {
                showAuthenticationDialog(context: context);
              },
            );
          },
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          currentIndex: currentIndex.value,
          onTap: (index) {
            if (pages[index].needAuthentication) {
              checkAuthentication(
                ref: ref,
                authenticated: (authentication) {
                  currentIndex.value = index;
                },
                notAuthenticated: () {
                  showAuthenticationDialog(context: context);
                },
              );
            } else {
              currentIndex.value = index;
            }
          },
          selectedItemColor: colorScheme.onSurface,
          unselectedItemColor: colorScheme.onSurfaceVariant,
          items: [
            for (final page in pages)
              BottomNavigationBarItem(
                icon: Icon(page.icon),
                activeIcon: Icon(page.icon),
                label: page.title,
              ),
          ],
        ),
      ),
    );
  }
}
