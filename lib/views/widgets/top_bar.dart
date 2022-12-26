import 'package:cyarty/views/rooms/rooms.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            InkWell(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: const Icon(
                Icons.menu,
                size: 26,
              ),
            ),
            const Gap(20),
            Image.asset('assets/images/cyarty_logo.png'),
          ],
        ),
        Row(
          children: [
            InkWell(
              onTap: () {
                Get.to(() => RoomScreen());
              },
              child: const Icon(
                Icons.chat,
                size: 26,
              ),
            ),
          ],
        )
      ],
    );
  }
}
