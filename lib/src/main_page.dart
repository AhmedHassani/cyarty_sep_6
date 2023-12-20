import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/news/news_page.dart';
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

import "posts/post_add_page.dart";
import "posts/posts_page.dart";

class MainPage extends HookConsumerWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = useState(0);
    final l10n = context.l10n;

    final pages = [
      (
        widget: const PostsPage(),
        icon: Icons.house,
        title: l10n.home,
      ),
      (
        widget: const NewsPage(),
        icon: FontAwesomeIcons.bell,
        title: l10n.notifications,
      ),
    ];

    return Scaffold(
      body: pages[index.value].widget,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        foregroundColor: Theme.of(context).colorScheme.onSecondary,
        onPressed: () {
          ifAuthenticated(
            ref: ref,
            authenticated: (authentication) {
              Navigator.of(context).pushRouteAndRemoveUntil(
                const PostAddPage(),
              );
            },
            notAuthenticated: () {
              showAuthenticationDialog(context: context);
            },
          );
        },
        child: const Icon(
          Icons.add,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: index.value,
        onTap: index.update,
        selectedItemColor: Theme.of(context).colorScheme.onSurface,
        unselectedItemColor: Theme.of(context).colorScheme.onSurfaceVariant,
        items: [
          for (final page in pages)
            BottomNavigationBarItem(
              icon: Icon(page.icon),
              activeIcon: Icon(page.icon),
              label: page.title,
            ),
        ],
      ),
    );
  }
}
