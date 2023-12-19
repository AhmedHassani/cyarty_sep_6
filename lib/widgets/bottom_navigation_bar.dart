import "package:cyarty/views/news/news_page.dart";
import "package:cyarty/views/posts/posts_page.dart";
import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";

class AppBottomNavigationBar extends StatelessWidget {
  final int active;

  const AppBottomNavigationBar({super.key, required this.active});
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: active,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedItemColor: Colors.black,
      onTap: (value) {
        if (value == 0) {
          Navigator.of(context)
              .pushRouteAndRemoveUntil(() => const PostsPage());
        } else {
          Navigator.of(context).pushRouteAndRemoveUntil(() => const NewsPage());
        }
      },
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.house), label: "HOME"),
        BottomNavigationBarItem(
          icon: Icon(FontAwesomeIcons.newspaper),
          label: "HOME",
        ),
      ],
    );
  }
}
