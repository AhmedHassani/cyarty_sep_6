import "package:cyarty/l10n/l10n.dart";
import "package:cyarty/views/news/news_page.dart";
import "package:cyarty/views/posts/post_add_page.dart";
import "package:cyarty/src/authentication_guard.dart";
import "package:cyarty/views/posts/posts_page.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:useful_hook/useful_hook.dart";

import "../../config/constant.dart";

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
        backgroundColor: secondaryColor,
        onPressed: () {
          ifAuthenticated(
            ref: ref,
            authenticated: (authentication) {
              Get.offAll(PostAddPage.new);
            },
            notAuthenticated: () {},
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
