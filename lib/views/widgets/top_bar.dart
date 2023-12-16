import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/views/posts/authentication_guard.dart";
import "package:cyarty/views/rooms/rooms.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

class DefaultAppBar extends StatefulWidget implements PreferredSizeWidget {
  const DefaultAppBar({super.key});

  @override
  State<DefaultAppBar> createState() => _DefaultAppBarState();

  @override
  Size get preferredSize => AppBar().preferredSize;
}

class _DefaultAppBarState extends State<DefaultAppBar> {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Theme.of(context).colorScheme.onBackground,
        ),
      ),
      child: AppBar(
        title: FittedBox(child: Assets.images.cyartyLogo.image()),
        actions: [
          IconButton(
            onPressed: () {
              runIfAuthenticated(
                context: context,
                () => Get.to(() => const RoomPage()),
              );
            },
            icon: const Icon(Icons.chat),
          ),
        ],
      ),
    );
  }
}
