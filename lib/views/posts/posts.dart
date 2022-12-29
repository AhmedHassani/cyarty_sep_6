import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/posts_controller.dart';
import 'package:cyarty/database/user.dart';
import 'package:cyarty/model/response/post.dart';
import 'package:cyarty/views/chat/chat.dart';
import 'package:cyarty/views/comment/comments.dart';
import 'package:cyarty/views/comment/post_comment.dart';

import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class PostsPage extends StatelessWidget {
  PostsController postsController = Get.put<PostsController>(PostsController());
  Box users = Get.find<Box>(tag: USER);
  @override
  Widget build(BuildContext context) {
    UserResult userResult = users.get('user');
    GlobalKey _formKey = GlobalKey<FormState>();
    final _searchEditingController = TextEditingController();

    final _border = OutlineInputBorder(
      borderSide: const BorderSide(width: 0, color: Colors.transparent),
      borderRadius: BorderRadius.circular(
        15,
      ),
    );
    final size = MediaQuery.of(context).size;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffE8ECF0),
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
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TopBar(),
                            const Gap(25),
                            SizedBox(
                              width: size.width,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: Form(
                                      key: _formKey,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: SizedBox(
                                          height: size.height * 0.05,
                                          child: TextFormField(
                                            controller:
                                                _searchEditingController,
                                            decoration: InputDecoration(
                                              border: _border,
                                              filled: true,
                                              fillColor: Colors.white,
                                              enabledBorder: _border,
                                              errorBorder: _border,
                                              focusedBorder: _border,
                                              disabledBorder: _border,
                                              hintText: 'Search'.tr,
                                              alignLabelWithHint: true,
                                              prefixIcon: const Icon(
                                                FontAwesomeIcons.search,
                                                size: 18,
                                              ),
                                              suffixIcon: Obx(
                                                () => postsController
                                                        .searchClose.value
                                                    ? const SizedBox(
                                                        width: 0,
                                                        height: 0,
                                                      )
                                                    : IconButton(
                                                        onPressed: () {
                                                          postsController
                                                              .clearSearch();
                                                          _searchEditingController
                                                              .text = '';
                                                        },
                                                        icon: const Icon(
                                                          FontAwesomeIcons
                                                              .close,
                                                        ),
                                                      ),
                                              ),
                                              labelStyle: const TextStyle(
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        postsController.searchPost(
                                            _searchEditingController.text);
                                        print(_searchEditingController.text);
                                      },
                                      child: Container(
                                        height: size.height * 0.05,
                                        width: size.width * 0.006,
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(12)),
                                        child: const Icon(
                                          FontAwesomeIcons.search,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                'SERVICES'.tr,
                                style: TextStyle(
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const Gap(5),
                            Obx(() => SizedBox(
                                  height: size.height * 0.06,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    shrinkWrap: true,
                                    itemCount:
                                        postsController.categories.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                          onTap: () {
                                            postsController.setFilter(
                                                postsController
                                                    .categories[index]);
                                          },
                                          child: Obx(
                                            () => Container(
                                              margin: const EdgeInsets.all(8),
                                              padding: const EdgeInsets.all(8),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: postsController
                                                            .filter.value ==
                                                        postsController
                                                            .categories[index]
                                                    ? const Color(0xff004ABC)
                                                    : Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Text(
                                                postsController
                                                    .categories[index],
                                                style: TextStyle(
                                                    color: postsController
                                                                .filter.value ==
                                                            postsController
                                                                    .categories[
                                                                index]
                                                        ? Colors.white
                                                        : Colors.black),
                                              ),
                                            ),
                                          ));
                                    },
                                  ),
                                )),
                            Gap(10),
                            ListView.separated(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              primary: true,
                              itemBuilder: (context, int index) {
                                Post post = postsController.posts[index];
                                return GestureDetector(
                                  onTap: () {
                                    Get.offAll(() => PostComment(post: post));
                                  },
                                  child: Container(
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
                                                    Icon(Icons.adaptive.more),
                                                    const Gap(4),
                                                    Expanded(
                                                      child: Container(
                                                        height: 30,
                                                        width: post.serviceType!
                                                                .name!.length *
                                                            9,
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                          right: 6,
                                                          left: 6,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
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
                                                          post.serviceType!
                                                              .name!,
                                                          style: const TextStyle(
                                                              fontSize: 11,
                                                              color: Color(
                                                                  0xff252B32)),
                                                        ),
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
                                          child: post.images!.length == 1
                                              ? LayoutBuilder(builder:
                                                  (context, constraint) {
                                                  return Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      Container(
                                                        color: Colors.black,
                                                        width: double.infinity,
                                                        child:
                                                            CachedNetworkImage(
                                                          imageUrl: getImage(
                                                            post.images!.first
                                                                .imagePath!,
                                                          ),
                                                          height: constraint
                                                              .maxHeight,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                      Container(
                                                        color: Colors.black
                                                            .withOpacity(
                                                          0.2,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8.0),
                                                        child: Align(
                                                          alignment: Alignment
                                                              .topRight,
                                                          child: Container(
                                                            height: 30,
                                                            width: post.price!
                                                                    .length *
                                                                11,
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(7),
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                15,
                                                              ),
                                                            ),
                                                            alignment: Alignment
                                                                .center,
                                                            child: Text(
                                                              '${oCcy.format(
                                                                double.parse(
                                                                  post.price!,
                                                                ),
                                                              )} \$',
                                                              style: const TextStyle(
                                                                  fontSize: 11,
                                                                  color: Colors
                                                                      .green),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(16.0),
                                                        child: Align(
                                                          alignment: Alignment
                                                              .bottomCenter,
                                                          child: Container(
                                                            height: 45,
                                                            width: size.width *
                                                                0.8,
                                                            decoration:
                                                                const BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .only(
                                                                bottomLeft: Radius
                                                                    .circular(
                                                                        15),
                                                                bottomRight:
                                                                    Radius
                                                                        .circular(
                                                                            15),
                                                              ),
                                                            ),
                                                            alignment: Alignment
                                                                .center,
                                                            child: Padding(
                                                              padding: const EdgeInsets
                                                                      .symmetric(
                                                                  horizontal:
                                                                      6),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Gap(5),
                                                                  GestureDetector(
                                                                    onTap: () {
                                                                      Get.offAll(
                                                                        () =>
                                                                            CommentsPage(
                                                                          id: post
                                                                              .id!,
                                                                        ),
                                                                      );
                                                                    },
                                                                    child:
                                                                        const Icon(
                                                                      FontAwesomeIcons
                                                                          .solidMessage,
                                                                      color: Color(
                                                                          0xff252B32),
                                                                    ),
                                                                  ),
                                                                  const Padding(
                                                                    padding:
                                                                        EdgeInsets.all(
                                                                            6.0),
                                                                    child:
                                                                        VerticalDivider(
                                                                      color: Colors
                                                                          .black,
                                                                      thickness:
                                                                          2,
                                                                    ),
                                                                  ),
                                                                  GestureDetector(
                                                                    onTap: post.user!.id ==
                                                                            userResult.id
                                                                        ? () {}
                                                                        : () {
                                                                            print(post.user!.phone);
                                                                            callNumber(post.user!.phone!);
                                                                          },
                                                                    child:
                                                                        const Icon(
                                                                      FontAwesomeIcons
                                                                          .phone,
                                                                    ),
                                                                  ),
                                                                  const Padding(
                                                                    padding:
                                                                        EdgeInsets.all(
                                                                            6.0),
                                                                    child:
                                                                        VerticalDivider(
                                                                      color: Colors
                                                                          .black,
                                                                      thickness:
                                                                          2,
                                                                    ),
                                                                  ),
                                                                  GestureDetector(
                                                                    onTap: post.user!.id ==
                                                                            userResult.id
                                                                        ? () {
                                                                            print('object');
                                                                          }
                                                                        : () {
                                                                            Get.to(
                                                                              () => ChatScreen(recipientId: post.userId!, name: post.user!.name!),
                                                                            );
                                                                          },
                                                                    child:
                                                                        const Icon(
                                                                      FontAwesomeIcons
                                                                          .solidCommentDots,
                                                                      color: Color(
                                                                          0xff252B32),
                                                                    ),
                                                                  ),
                                                                  const Gap(5),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                })
                                              : CarouselSlider(
                                                  items: post.images!
                                                      .map(
                                                        (e) => e.imagePath ==
                                                                    null ||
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
                                                                            const EdgeInsets.all(8.0),
                                                                        child:
                                                                            Align(
                                                                          alignment:
                                                                              Alignment.topRight,
                                                                          child:
                                                                              Container(
                                                                            height:
                                                                                30,
                                                                            width:
                                                                                post.price!.length * 11,
                                                                            padding:
                                                                                const EdgeInsets.all(7),
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              color: Colors.white,
                                                                              borderRadius: BorderRadius.circular(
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
                                                                              style: const TextStyle(fontSize: 11, color: Colors.green),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Padding(
                                                                        padding:
                                                                            const EdgeInsets.all(16.0),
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
                                                                              color: Colors.white,
                                                                              borderRadius: BorderRadius.only(
                                                                                bottomLeft: Radius.circular(15),
                                                                                bottomRight: Radius.circular(15),
                                                                              ),
                                                                            ),
                                                                            alignment:
                                                                                Alignment.center,
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 6),
                                                                              child: Row(
                                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                children: [
                                                                                  Gap(5),
                                                                                  GestureDetector(
                                                                                    onTap: () {
                                                                                      Get.offAll(
                                                                                        () => CommentsPage(
                                                                                          id: post.id!,
                                                                                        ),
                                                                                      );
                                                                                    },
                                                                                    child: Icon(
                                                                                      FontAwesomeIcons.solidMessage,
                                                                                      color: Color(0xff252B32),
                                                                                    ),
                                                                                  ),
                                                                                  Padding(
                                                                                    padding: const EdgeInsets.all(6.0),
                                                                                    child: VerticalDivider(
                                                                                      color: Colors.black,
                                                                                      thickness: 2,
                                                                                    ),
                                                                                  ),
                                                                                  GestureDetector(
                                                                                    onTap: () {
                                                                                      print(post.user!.phone);
                                                                                      callNumber(post.user!.phone!);
                                                                                    },
                                                                                    child: Icon(
                                                                                      FontAwesomeIcons.phone,
                                                                                    ),
                                                                                  ),
                                                                                  Padding(
                                                                                    padding: const EdgeInsets.all(6.0),
                                                                                    child: VerticalDivider(
                                                                                      color: Colors.black,
                                                                                      thickness: 2,
                                                                                    ),
                                                                                  ),
                                                                                  GestureDetector(
                                                                                    onTap: post.user!.id == userResult.id
                                                                                        ? () {
                                                                                            print(post.user!.id);
                                                                                          }
                                                                                        : () {
                                                                                            Get.to(
                                                                                              () => ChatScreen(recipientId: post.userId!, name: post.user!.name!),
                                                                                            );
                                                                                          },
                                                                                    child: const Icon(
                                                                                      FontAwesomeIcons.solidCommentDots,
                                                                                      color: Color(0xff252B32),
                                                                                    ),
                                                                                  ),
                                                                                  const Gap(5),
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
                                                                width:
                                                                    size.width,
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/car_parts.png',
                                                                  fit: BoxFit
                                                                      .fill,
                                                                  width: size
                                                                      .width,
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
                                  ),
                                );
                              },
                              separatorBuilder: (context, int index) {
                                return Gap(15);
                              },
                              itemCount: postsController.posts.length,
                            ),
                            postsController.loadeMore.value == true
                                ? Center(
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
