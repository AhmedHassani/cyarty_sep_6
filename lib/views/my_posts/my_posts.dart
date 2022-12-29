import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/my_post_controller.dart';
import 'package:cyarty/model/response/post.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class MyPosts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    MyPostsController postsController =
        Get.put<MyPostsController>(MyPostsController());
    final size = MediaQuery.of(context).size;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffE8ECF0),
      drawer: Drawer(
          child: CustomDrawer(
              active: "My Posts") // Populate the Drawer in the next step.
          ),
      body: SafeArea(
        child: Obx(
          () => postsController.loading.value
              ? const Center(
                  child: CircularProgressIndicator(color: secondaryColor),
                )
              : SingleChildScrollView(
                  child: SizedBox(
                    width: size.width,
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TopBar(),
                            const Gap(25),
                            ListView.separated(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, int index) {
                                  Post post = postsController.posts[index];
                                  return Container(
                                    width: size.width,
                                    height: size.height * 0.42,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Gap(10),
                                        Expanded(
                                          flex: 2,
                                          child: Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  height: size.height * 0.04,
                                                  child: Row(
                                                    children: [
                                                      const CircleAvatar(
                                                        backgroundColor:
                                                            secondaryColor,
                                                        backgroundImage:
                                                            AssetImage(
                                                          'assets/images/user.png',
                                                        ),
                                                        radius: 18,
                                                      ),
                                                      const Gap(15),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Visibility(
                                                            visible: post.user!
                                                                    .userType !=
                                                                "vendor",
                                                            child: Text(
                                                              post.user!.name!
                                                                  .toUpperCase(),
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                          ),
                                                          Visibility(
                                                            visible: post.user!
                                                                    .userType ==
                                                                "vendor",
                                                            child: Text(
                                                              post.service == null
                                                                  ? post.user!
                                                                      .name!
                                                                  : post
                                                                      .service!
                                                                      .name!
                                                                      .toUpperCase(),
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 14,
                                                                color:
                                                                    Colors.grey,
                                                              ),
                                                            ),
                                                          ),
                                                          Text(
                                                            post.postedAgo!,
                                                            style: TextStyle(
                                                              fontSize: 9,
                                                              color: Colors.grey
                                                                  .withOpacity(
                                                                      0.8),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    GestureDetector(
                                                        onTap: () {
                                                          showAdaptiveActionSheet(
                                                            context: context,
                                                            actions: <
                                                                BottomSheetAction>[
                                                              BottomSheetAction(
                                                                title: Center(
                                                                  child: Text(
                                                                    'DELETE POST'
                                                                        .tr,
                                                                    style:
                                                                        const TextStyle(
                                                                      fontSize:
                                                                          14,
                                                                    ),
                                                                  ),
                                                                ),
                                                                onPressed: (_) {
                                                                  postsController
                                                                      .deletePost(
                                                                          post.id!);
                                                                },
                                                              ),
                                                            ],
                                                            cancelAction: CancelAction(
                                                                title: const Text(
                                                                    'Cancel')),
                                                          );
                                                        },
                                                        child: Icon(Icons
                                                            .adaptive.more)),
                                                    const Gap(4),
                                                    Container(
                                                      height: 30,
                                                      width: post.serviceType!
                                                              .name!.length *
                                                          9,
                                                      padding:
                                                          const EdgeInsets.only(
                                                        right: 6,
                                                        left: 6,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xffEFF3F8),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                          15,
                                                        ),
                                                      ),
                                                      alignment:
                                                          Alignment.center,
                                                      child: Text(
                                                        post.serviceType!.name!,
                                                        style: const TextStyle(
                                                            fontSize: 11,
                                                            color: Color(
                                                                0xff252B32)),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Gap(10),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              post.content!,
                                              maxLines: 2,
                                              style: TextStyle(
                                                color: Colors.grey
                                                    .withOpacity(0.7),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const Gap(5),
                                        Expanded(
                                          flex: 6,
                                          child: CarouselSlider(
                                            items: post.images!
                                                .map(
                                                  (e) =>
                                                      e.imagePath == null ||
                                                              e.imagePath!
                                                                  .contains(
                                                                      'png') ||
                                                              e.imagePath!
                                                                  .contains(
                                                                      'jpg') ||
                                                              e.imagePath!
                                                                  .contains(
                                                                      'jpeg')
                                                          ? LayoutBuilder(
                                                              builder: (context,
                                                                  constraint) {
                                                              return Container(
                                                                color: Colors
                                                                    .indigo,
                                                                height: constraint
                                                                    .maxHeight,
                                                                child: Stack(
                                                                  fit: StackFit
                                                                      .expand,
                                                                  children: [
                                                                    Container(
                                                                      color: Colors
                                                                          .black,
                                                                      width: double
                                                                          .infinity,
                                                                      child:
                                                                          CachedNetworkImage(
                                                                        imageUrl:
                                                                            getImage(
                                                                          e.imagePath!,
                                                                        ),
                                                                        height:
                                                                            constraint.maxHeight,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      color: Colors
                                                                          .black
                                                                          .withOpacity(
                                                                        0.2,
                                                                      ),
                                                                    ),
                                                                    Padding(
                                                                      padding:
                                                                          const EdgeInsets.all(
                                                                              8.0),
                                                                      child:
                                                                          Align(
                                                                        alignment:
                                                                            Alignment.topRight,
                                                                        child:
                                                                            Container(
                                                                          height:
                                                                              30,
                                                                          width:
                                                                              post.price!.length * 9,
                                                                          padding:
                                                                              const EdgeInsets.all(6),
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            color:
                                                                                Colors.white,
                                                                            borderRadius:
                                                                                BorderRadius.circular(
                                                                              15,
                                                                            ),
                                                                          ),
                                                                          alignment:
                                                                              Alignment.center,
                                                                          child:
                                                                              Text(
                                                                            '${oCcy.format(
                                                                              double.parse(
                                                                                post.price!,
                                                                              ),
                                                                            )} \$',
                                                                            style:
                                                                                const TextStyle(fontSize: 11, color: Colors.green),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Padding(
                                                                      padding: const EdgeInsets
                                                                              .all(
                                                                          16.0),
                                                                      child:
                                                                          Align(
                                                                        alignment:
                                                                            Alignment.bottomCenter,
                                                                        child:
                                                                            Container(
                                                                          height:
                                                                              36,
                                                                          width:
                                                                              size.width * 0.8,
                                                                          decoration:
                                                                              const BoxDecoration(
                                                                            color:
                                                                                Colors.white,
                                                                            borderRadius:
                                                                                BorderRadius.only(
                                                                              bottomLeft: Radius.circular(15),
                                                                              bottomRight: Radius.circular(15),
                                                                            ),
                                                                          ),
                                                                          alignment:
                                                                              Alignment.center,
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                const EdgeInsets.symmetric(horizontal: 6),
                                                                            child:
                                                                                Row(
                                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                              crossAxisAlignment: CrossAxisAlignment.center,
                                                                              children: const [
                                                                                Gap(5),
                                                                                Icon(
                                                                                  FontAwesomeIcons.solidMessage,
                                                                                  color: Color(0xff252B32),
                                                                                ),
                                                                                Padding(
                                                                                  padding: const EdgeInsets.all(6.0),
                                                                                  child: VerticalDivider(
                                                                                    color: Colors.black,
                                                                                    thickness: 2,
                                                                                  ),
                                                                                ),
                                                                                Icon(
                                                                                  FontAwesomeIcons.phone,
                                                                                ),
                                                                                Padding(
                                                                                  padding: const EdgeInsets.all(6.0),
                                                                                  child: VerticalDivider(
                                                                                    color: Colors.black,
                                                                                    thickness: 2,
                                                                                  ),
                                                                                ),
                                                                                Icon(
                                                                                  FontAwesomeIcons.solidCommentDots,
                                                                                  color: Color(0xff252B32),
                                                                                ),
                                                                                Gap(5),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              );
                                                            })
                                                          : SizedBox(
                                                              width: size.width,
                                                              child:
                                                                  Image.asset(
                                                                'assets/images/car_parts.png',
                                                                fit:
                                                                    BoxFit.fill,
                                                                width:
                                                                    size.width,
                                                              ),
                                                            ),
                                                )
                                                .toList(),
                                            options: CarouselOptions(
                                              viewportFraction: 1.0,
                                              enlargeCenterPage: false,
                                              autoPlay: true,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                separatorBuilder: (context, int index) {
                                  return Gap(15);
                                },
                                itemCount: postsController.posts.length)
                          ]),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
