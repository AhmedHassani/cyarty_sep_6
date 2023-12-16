import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/edit_profile.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/views/posts/cars_for_rental.dart";
import "package:cyarty/views/posts/cars_for_sale_post.dart";
import "package:cyarty/views/posts/road_assistant_post.dart";
import "package:cyarty/views/posts/spare_parts_post.dart";
import "package:cyarty/views/posts/workshop_post.dart";
import "package:cyarty/views/widgets/custom_drawer.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";

import "package:get/get.dart";
import "package:hive/hive.dart";

class AddPost extends StatefulWidget {
  const AddPost({super.key});

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  Box users = Get.find<Box>(tag: userTag);

  @override
  Widget build(BuildContext context) {
    EditProfileController editProfileController =
        Get.put(EditProfileController());
    UserResult userResult = users.get("user");
    print(userResult.serviceType);
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const CustomDrawer(
        active: "Home",
      ),
      body: Obx(
        () => editProfileController.loading.value
            ? const Center(
                child: CircularProgressIndicator(color: secondaryColor),
              )
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const DefaultAppBar(),
                      const SizedBox.square(dimension: 15),
                      Text(
                        "WHAT DO YOU WANT TO POST?".tr,
                        style: const TextStyle(
                          fontSize: 14,
                          color: secondaryColor,
                        ),
                      ),
                      const SizedBox.square(dimension: 20),
                      Visibility(
                        visible: editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                null ||
                            editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                1,
                        child: GestureDetector(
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
                            child: Text(
                              "Cars For Sale".tr,
                              style: const TextStyle(
                                color: secondaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox.square(dimension: 5),
                      Visibility(
                        visible: editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                null ||
                            editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                4,
                        child: GestureDetector(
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
                            child: Text(
                              "Spare parts".tr,
                              style: const TextStyle(
                                color: secondaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox.square(dimension: 5),
                      Visibility(
                        visible: editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                null ||
                            editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                5,
                        child: GestureDetector(
                          onTap: () {
                            Get.to(() => const WorkshopPostPage());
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
                            child: Text(
                              "Workshops".tr,
                              style: const TextStyle(
                                color: secondaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox.square(dimension: 5),
                      Visibility(
                        visible: editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                null ||
                            editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                3,
                        child: GestureDetector(
                          onTap: () {
                            Get.to(() => const RoadAssistant());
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
                            child: Text(
                              "Road Assistance".tr,
                              style: const TextStyle(
                                color: secondaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox.square(dimension: 5),
                      Visibility(
                        visible: editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                null ||
                            editProfileController
                                    .profile.value.service?.serviceTypeId ==
                                2,
                        child: GestureDetector(
                          onTap: () {
                            Get.offAll(() => const CarsOfRentalPost());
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
                            child: Text(
                              "Cars Rental".tr,
                              style: const TextStyle(
                                color: secondaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
