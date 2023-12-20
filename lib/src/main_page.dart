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
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index.value,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Theme.of(context).colorScheme.onSurface,
        onTap: index.update,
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
