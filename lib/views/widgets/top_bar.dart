import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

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
            Gap(20),
            Image.asset('assets/images/cyarty_logo.png'),
          ],
        ),
        Row(
          children: [
            Icon(
              Icons.message,
              size: 26,
            ),
            Gap(10),
            Icon(
              Icons.notifications_outlined,
              size: 26,
            ),
          ],
        )
      ],
    );
  }
}
