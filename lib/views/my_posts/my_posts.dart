import "package:cached_network_image/cached_network_image.dart";
import "package:carousel_slider/carousel_slider.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/my_post_controller.dart";
import "package:cyarty/model/response/post.dart";
import "package:cyarty/views/comment/post_comment.dart";
import "package:cyarty/views/posts/component/post_detail.dart";
import "package:cyarty/views/posts/component/post_header.dart";
import "package:cyarty/views/widgets/custom_drawer.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";

import "package:get/get.dart";

class MyPosts extends StatelessWidget {
  const MyPosts({super.key});

  @override
  Widget build(BuildContext context) {
    MyPostsController postsController =
        Get.put<MyPostsController>(MyPostsController());
    final size = MediaQuery.sizeOf(context);
    // TODO: implement build
    return Scaffold(
      backgroundColor: const Color(0xffE8ECF0),
      drawer: const Drawer(
          child: CustomDrawer(
              active: "My Posts",), // Populate the Drawer in the next step.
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
                            const TopBar(),
                            const SizedBox.square(dimension: 25),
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
                                        SizedBox.square(
                                            dimension: size.height * 0.013,),
                                        PostUserHeader(
                                          size: size,
                                          post: post,
                                          myPost: true,
                                        ),
                                        const SizedBox.square(dimension: 10),
                                        PostDetail(post: post, size: size),
                                        const SizedBox.square(dimension: 5),
                                        Expanded(
                                            flex: 6,
                                            child: SizedBox(
                                              width: size.width,
                                              child: LayoutBuilder(builder:
                                                  (context, constraint) {
                                                return GestureDetector(
                                                  onTap: () {
                                                    Get.to(() => PostComment(
                                                        post: postsController
                                                            .posts[index],),);
                                                  },
                                                  child: Stack(
                                                    fit: StackFit.expand,
                                                    children: [
                                                      GestureDetector(
                                                        child: SizedBox(
                                                          width:
                                                              double.infinity,
                                                          child: post.images!
                                                                      .length ==
                                                                  1
                                                              ? CachedNetworkImage(
                                                                  imageUrl:
                                                                      getImage(
                                                                    post
                                                                        .images!
                                                                        .first
                                                                        .imagePath!,
                                                                  ),
                                                                  height: constraint
                                                                      .maxHeight,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                )
                                                              : CarouselSlider(
                                                                  items: post
                                                                      .images!
                                                                      .map((e) => e.imagePath == null ||
                                                                              e.imagePath!.contains("png") ||
                                                                              e.imagePath!.contains("jpg") ||
                                                                              e.imagePath!.contains("jpeg")
                                                                          ? Container(
                                                                              color: Colors.indigo,
                                                                              height: constraint.maxHeight,
                                                                              child: Container(
                                                                                color: Colors.black,
                                                                                width: double.infinity,
                                                                                child: CachedNetworkImage(
                                                                                  imageUrl: getImage(
                                                                                    e.imagePath!,
                                                                                  ),
                                                                                  height: constraint.maxHeight,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                            )
                                                                          : Container(),)
                                                                      .toList(),
                                                                  options: CarouselOptions(
                                                                      viewportFraction:
                                                                          1.0,
                                                                      enlargeCenterPage:
                                                                          false,
                                                                      disableCenter:
                                                                          true,
                                                                      autoPlay:
                                                                          true,
                                                                      padEnds:
                                                                          false,),
                                                                ),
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
                                                            height:
                                                                size.height *
                                                                    0.035,
                                                            width: post.price!
                                                                    .length *
                                                                size.width *
                                                                0.022,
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
                                                              "${oCcy.format(
                                                                double.parse(
                                                                  post.price!,
                                                                ),
                                                              )} \$",
                                                              style: TextStyle(
                                                                  fontSize:
                                                                      size.height *
                                                                          0.012,
                                                                  color: Colors
                                                                      .green,),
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
                                                            height:
                                                                size.height *
                                                                    0.04,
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
                                                                        15,),
                                                                bottomRight:
                                                                    Radius
                                                                        .circular(
                                                                            15,),
                                                              ),
                                                            ),
                                                            alignment: Alignment
                                                                .center,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          6,),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  const SizedBox
                                                                      .square(
                                                                      dimension:
                                                                          5,),
                                                                  GestureDetector(
                                                                    onTap:
                                                                        () {},
                                                                    child: Icon(
                                                                      FontAwesomeIcons
                                                                          .solidMessage,
                                                                      color: const Color(
                                                                          0xff252B32,),
                                                                      size: size
                                                                              .height *
                                                                          0.025,
                                                                    ),
                                                                  ),
                                                                  const Padding(
                                                                    padding:
                                                                        EdgeInsets.all(
                                                                            6.0,),
                                                                    child:
                                                                        VerticalDivider(
                                                                      color: Colors
                                                                          .black,
                                                                      thickness:
                                                                          2,
                                                                    ),
                                                                  ),
                                                                  GestureDetector(
                                                                    child: Icon(
                                                                      FontAwesomeIcons
                                                                          .phone,
                                                                      size: size
                                                                              .height *
                                                                          0.025,
                                                                    ),
                                                                  ),
                                                                  const Padding(
                                                                    padding:
                                                                        EdgeInsets.all(
                                                                            6.0,),
                                                                    child:
                                                                        VerticalDivider(
                                                                      color: Colors
                                                                          .black,
                                                                      thickness:
                                                                          2,
                                                                    ),
                                                                  ),
                                                                  GestureDetector(
                                                                    onTap: () {
                                                                      print(
                                                                          "object",);
                                                                    },
                                                                    child: Icon(
                                                                      FontAwesomeIcons
                                                                          .solidCommentDots,
                                                                      color: const Color(
                                                                          0xff252B32,),
                                                                      size: size
                                                                              .height *
                                                                          0.025,
                                                                    ),
                                                                  ),
                                                                  const SizedBox
                                                                      .square(
                                                                      dimension:
                                                                          5,),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },),
                                            ),),
                                      ],
                                    ),
                                  );
                                },
                                separatorBuilder: (context, int index) {
                                  return const SizedBox.square(dimension: 15);
                                },
                                itemCount: postsController.posts.length,),
                          ],),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
