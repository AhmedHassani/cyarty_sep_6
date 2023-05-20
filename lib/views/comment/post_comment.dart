import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cyarty/controller/posts_controller.dart';
import 'package:cyarty/views/chat/chat.dart';
import 'package:cyarty/views/comment/comments.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';

import 'package:cyarty/config/constant.dart';
import 'package:cyarty/model/response/post.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:iconsax/iconsax.dart';

import '../../config/functions.dart';
import '../../controller/settings_controller.dart';

class PostComment extends StatelessWidget {
  TextEditingController commentController = TextEditingController();
  Post post;
  PostComment({
    Key? key,
    required this.post,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Box tokenBox = Get.find<Box>(tag: TOKEN);
    PostsController postsController =
        Get.put<PostsController>(PostsController());
    SettingsController langController = Get.put(SettingsController());

    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      resizeToAvoidBottomInset: false,
      drawer: CustomDrawer(active: "Home"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TopBar(),
                  const Gap(15),
                  const BackButton(),
                  const Gap(15),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: size.height * 0.04,
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: secondaryColor,
                            backgroundImage: const AssetImage(
                              'assets/images/user.png',
                            ),
                            radius: size.height * 0.02,
                          ),
                          const Gap(15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Visibility(
                                visible: post.user!.userType != "vendor",
                                child: Text(
                                  post.user!.name!.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: size.height * 0.015,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: post.user!.userType == "vendor",
                                child: Text(
                                  post.service == null
                                      ? post.user!.name!
                                      : post.service!.name!.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: size.height * 0.015,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              Text(
                                post.postedAgo!,
                                style: TextStyle(
                                  fontSize: size.height * 0.01,
                                  color: Colors.grey.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(10),
                  Flexible(
                    child: SizedBox(
                      height: size.height * 0.35,
                      child: LayoutBuilder(
                        builder: (context, constraint) {
                          return Container(
                            color: Colors.indigo,
                            height: constraint.maxHeight,
                            width: double.infinity,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Container(
                                  color: Colors.black,
                                  child: post.images!.length == 1
                                      ? CachedNetworkImage(
                                          imageUrl: getImage(
                                            post.images!.first.imagePath!,
                                          ),
                                          fit: BoxFit.fill,
                                        )
                                      : CarouselSlider(
                                          items: post.images!
                                              .map((e) => e.imagePath == null ||
                                                      e.imagePath!
                                                          .contains('png') ||
                                                      e.imagePath!
                                                          .contains('jpg') ||
                                                      e.imagePath!
                                                          .contains('jpeg')
                                                  ? Container(
                                                      color: Colors.indigo,
                                                      height:
                                                          constraint.maxHeight,
                                                      width: double.infinity,
                                                      child: Container(
                                                        color: Colors.black,
                                                        child:
                                                            CachedNetworkImage(
                                                          imageUrl: getImage(
                                                            e.imagePath!,
                                                          ),
                                                          fit: BoxFit.fill,
                                                        ),
                                                      ))
                                                  : SizedBox(
                                                      width: size.width,
                                                      child: Image.asset(
                                                        'assets/images/car_parts.png',
                                                        fit: BoxFit.cover,
                                                        width: size.width,
                                                      ),
                                                    ))
                                              .toList(),
                                          options: CarouselOptions(
                                            viewportFraction: 1.0,
                                            enlargeCenterPage: false,
                                            autoPlay: true,
                                            disableCenter: true,
                                          ),
                                        ),
                                ),
                                Container(
                                  color: Colors.black.withOpacity(
                                    0.2,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Align(
                                    alignment: Alignment.topRight,
                                    child: Container(
                                      height: size.height * 0.03,
                                      width: post.price!.length *
                                          size.width *
                                          0.024,
                                      padding: const EdgeInsets.all(7),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(
                                          15,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        '${oCcy.format(
                                          double.parse(
                                            post.price!,
                                          ),
                                        )} \$',
                                        style: TextStyle(
                                            fontSize: size.height * 0.012,
                                            color: Colors.green),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const Gap(10),
                  Wrap(
                    runSpacing: 5,
                    spacing: 5,
                    children: [
                      Container(
                        width: size.width * 0.3,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xffEFF3F8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          post.serviceType!.name ?? '',
                          style: TextStyle(
                            fontSize: size.height * 0.012,
                            color: const Color(0xff004ABC),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: post.service?.name != null,
                        child: Container(
                          width: size.width * 0.3,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xffEFF3F8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            post.service?.name ?? '',
                            style: TextStyle(
                              fontSize: size.height * 0.012,
                              color: const Color(0xff004ABC),
                            ),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: post.service?.address != null,
                        child: Container(
                          width: size.width * 0.3,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color(0xffEFF3F8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            post.service?.address ?? '',
                            style: TextStyle(
                              fontSize: size.height * 0.012,
                              color: const Color(0xff004ABC),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: size.width * 0.3,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xffEFF3F8),
                        ),
                        alignment: Alignment.center,
                        // ignore: unrelated_type_equality_checks
                        child: langController.active_lang == 'ar'
                            ? Text(
                                '${post.user?.phone} +'.substring(1) ?? '',
                                style: TextStyle(
                                  fontSize: size.height * 0.012,
                                  color: const Color(0xff004ABC),
                                ),
                              )
                            : Text(
                                post.user?.phone ?? '',
                                style: TextStyle(
                                  fontSize: size.height * 0.012,
                                  color: const Color(0xff004ABC),
                                ),
                              ),
                      ),
                    ],
                  ),
                  const Gap(10),
                  Text(
                    post.content!,
                    maxLines: 6,
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      color: Colors.grey.withOpacity(0.7),
                      fontSize: size.height * 0.018,
                    ),
                  ),
                  const Gap(5),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(15.0),
        height: size.height * 0.14,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(35.0),
                ),
                child: GestureDetector(
                  onTap: () {
                    Get.offAll(CommentsPage(id: post.id!));
                  },
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xffEFF3F8),
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                          child: TextField(
                            controller: commentController,
                            onTap: () {
                              Get.offAll(CommentsPage(id: post.id!));
                            },
                            decoration: InputDecoration(
                                hintText: "Leave a comment".tr,
                                hintStyle: TextStyle(
                                    color: Colors.grey,
                                    fontSize: size.height * 0.013),
                                border: InputBorder.none),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // SizedBox(width: 10),
            // Container(
            //   padding: const EdgeInsets.all(15.0),
            //   decoration:
            //       BoxDecoration(color: secondaryColor, shape: BoxShape.circle),
            //   child: InkWell(
            //     child: Icon(
            //       Iconsax.send_1,
            //       color: Colors.white,
            //     ),
            //     onTap: () async {
            //       if (commentController.text.isNotEmpty) {
            //         bool result = await postsController.postComment(
            //             commentController.text, post.id!);
            //         if (result) {
            //           commentController.text = '';
            //           showSuccess('تم اضافة التعليق بنجاح');
            //         }
            //       }
            //     },
            //   ),
            // ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.all(15.0),
              decoration: const BoxDecoration(
                  color: secondaryColor, shape: BoxShape.circle),
              child: InkWell(
                child: Icon(
                  Iconsax.call,
                  color: Colors.white,
                  size: size.height * 0.02,
                ),
                onTap: () {
                  tokenBox.get(TOKEN, defaultValue: null) == null
                      ? showDialogUser()
                      : callNumber(post.user!.phone!);
                },
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.all(15.0),
              decoration: const BoxDecoration(
                  color: secondaryColor, shape: BoxShape.circle),
              child: InkWell(
                child: Icon(
                  FontAwesomeIcons.solidCommentDots,
                  color: Colors.white,
                  size: size.height * 0.02,
                ),
                onTap: () {
                  tokenBox.get(TOKEN, defaultValue: null) == null
                      ? showDialogUser()
                      : Get.to(
                          () => ChatScreen(
                              recipientId: post.userId!,
                              name: post.user!.name!),
                        );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
