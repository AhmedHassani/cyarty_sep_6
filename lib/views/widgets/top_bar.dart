import "package:cyarty/views/rooms/rooms.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";

import "../../config/constant.dart";
import "../../config/functions.dart";

class TopBar extends StatefulWidget {
  const TopBar({super.key});

  @override
  State<TopBar> createState() => _TopBarState();
}

class _TopBarState extends State<TopBar> {
  final tokenBox = Get.find<Box>(tag: tokenTag);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            InkWell(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Icon(
                Icons.menu,
                size: size.height * 0.028,
              ),
            ),
            const SizedBox.square(dimension: 20),
            SizedBox(
              width: size.width * 0.2,
              height: size.height * 0.04,
              child: FittedBox(
                fit: BoxFit.fill,
                child: Image.asset(
                  "assets/images/cyarty_logo.png",
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            InkWell(
              onTap: () {
                if (tokenBox.get(tokenTag, defaultValue: null) == null) {
                  showDialogUser();
                } else {
                  Get.to(() => const RoomPage());
                }
              },
              child: Icon(
                Icons.chat,
                size: size.height * 0.028,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
