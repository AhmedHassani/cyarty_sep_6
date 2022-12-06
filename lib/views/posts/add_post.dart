import 'package:cyarty/config/constant.dart';
import 'package:cyarty/views/posts/cars_for_rental.dart';
import 'package:cyarty/views/posts/cars_for_sale_post.dart';
import 'package:cyarty/views/posts/road_assistant_post.dart';
import 'package:cyarty/views/posts/spare_parts_post.dart';
import 'package:cyarty/views/posts/workshop_post.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class AddPost extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: CustomDrawer(
        active: 'Home',
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TopBar(),
            const Gap(15),
            const Text(
              "WHAT DO YOU WANT TO POST?",
              style: TextStyle(
                fontSize: 14,
                color: secondaryColor,
              ),
            ),
            const Gap(20),
            GestureDetector(
              onTap: () {
                Get.to(() => CarForSalePost());
              },
              child: Container(
                width: size.width,
                height: size.height * 0.06,
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Car for sale",
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const Gap(5),
            GestureDetector(
              onTap: () {
                Get.to(() => SpareParts());
              },
              child: Container(
                width: size.width,
                height: size.height * 0.06,
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Spare parts",
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const Gap(5),
            GestureDetector(
              onTap: () {
                Get.to(() => WorkshopPostScreen());
              },
              child: Container(
                width: size.width,
                height: size.height * 0.06,
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Workshops",
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const Gap(5),
            GestureDetector(
              onTap: () {
                Get.to(() => RoadAssistant());
              },
              child: Container(
                width: size.width,
                height: size.height * 0.06,
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Road assistant",
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const Gap(5),
            GestureDetector(
              onTap: () {
                Get.offAll(() => CarsOfRentalPost());
              },
              child: Container(
                width: size.width,
                height: size.height * 0.06,
                margin: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.white,
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Cars Renal",
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
