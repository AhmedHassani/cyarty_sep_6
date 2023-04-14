import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/posts_controller.dart';
import 'package:cyarty/views/posts/component/posts_category.dart';
import 'package:cyarty/views/posts/component/search_component.dart';

import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import 'component/post_card.dart';

class PostsPage extends StatelessWidget {
  PostsController postsController = Get.put<PostsController>(PostsController());
  Box users = Get.find<Box>(tag: USER);

  PostsPage({super.key});
  @override
  Widget build(BuildContext context) {
    //UserResult userResult = users.get('user');
    GlobalKey formKey = GlobalKey<FormState>();
    final searchEditingController = TextEditingController();
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      drawer: Drawer(
          child: CustomDrawer(
              active: "Home") // Populate the Drawer in the next step.
          ),
      body: SafeArea(
        child: Obx(
          () => postsController.loading.value
              ? const Center(
                  child: CircularProgressIndicator(color: secondaryColor),
                )
              : SingleChildScrollView(
                  primary: false,
                  controller: postsController.scrollController,
                  child: SizedBox(
                    width: size.width,
                    child: Padding(
                      padding: EdgeInsets.all(size.height * 0.01),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TopBar(),
                            Gap(size.height * 0.02),
                            PostSearchComponent(
                                size: size,
                                formKey: formKey,
                                searchEditingController:
                                    searchEditingController,
                                border: border,
                                postsController: postsController),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: size.height * 0.01),
                              child: Text(
                                'SERVICES'.tr,
                                style: TextStyle(
                                  fontSize: size.height * 0.013,
                                ),
                              ),
                            ),
                            const Gap(5),
                            PostsCategory(
                                size: size, postsController: postsController),
                            Gap(size.height * 0.01),
                            PostCard(
                              postsController: postsController,
                              size: size,
                              // userResult: userResult,
                            ),
                            postsController.loadeMore.value == true
                                ? const Center(
                                    child: CircularProgressIndicator(
                                        color: secondaryColor),
                                  )
                                : Container()
                          ]),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
