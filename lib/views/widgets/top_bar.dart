import 'package:cyarty/views/rooms/rooms.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
                Get.to(() => RoomScreen());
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
