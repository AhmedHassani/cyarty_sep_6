import 'package:cyarty/views/rooms/rooms.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../config/constant.dart';
import '../../config/functions.dart';

class TopBar extends StatelessWidget {
  Box tokenBox = Get.find<Box>(tag: tokenPrefKey);

  TopBar({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
            const Gap(20),
            SizedBox(
              width: size.width * 0.2,
              height: size.height * 0.04,
              child: FittedBox(
                fit: BoxFit.fill,
                child: Image.asset(
                  'assets/images/cyarty_logo.png',
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            InkWell(
              onTap: () {
                if (tokenBox.get(tokenPrefKey, defaultValue: null) == null) {
                  showDialogUser();
                } else {
                  Get.to(() => RoomScreen());
                }
              },
              child: Icon(
                Icons.chat,
                size: size.height * 0.028,
              ),
            ),
          ],
        )
      ],
    );
  }
}
