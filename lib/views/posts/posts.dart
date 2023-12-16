import "package:cached_network_image/cached_network_image.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/posts_controller.dart";
import "package:cyarty/views/chat/chat.dart";
import "package:cyarty/views/comment/comments.dart";
import "package:cyarty/views/comment/post_comment.dart";
import "package:cyarty/views/posts/component/post_detail.dart";
import "package:cyarty/views/posts/component/post_header.dart";
import "package:cyarty/views/posts/component/posts_category.dart";
import "package:cyarty/views/posts/component/search_component.dart";
import "package:cyarty/views/widgets/custom_drawer.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:flutter_swiper_plus/flutter_swiper_plus.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";

import "package:get/get.dart";
import "package:hive/hive.dart";

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  PostsController postsController = Get.put<PostsController>(PostsController());

  Box users = Get.find<Box>(tag: userTag);

  final Box tokenBox = Get.find<Box>(tag: tokenTag);

  @override
  Widget build(BuildContext context) {
    //UserResult userResult = users.get('user');
    GlobalKey formKey = GlobalKey<FormState>();
    final searchEditingController = TextEditingController();
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const Drawer(
        child: CustomDrawer(
          active: "Home",
        ), // Populate the Drawer in the next step.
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
                          const DefaultAppBar(),
                          SizedBox.square(dimension: size.height * 0.02),
                          PostSearchComponent(
                            size: size,
                            formKey: formKey,
                            searchEditingController: searchEditingController,
                            border: border,
                            postsController: postsController,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: size.height * 0.01,
                            ),
                            child: Text(
                              "SERVICES".tr,
                              style: TextStyle(
                                fontSize: size.height * 0.013,
                              ),
                            ),
                          ),
                          const SizedBox.square(dimension: 5),
                          PostsCategory(
                            size: size,
                            c: postsController,
                          ),
                          SizedBox.square(dimension: size.height * 0.01),
                          Obx(
                            () => ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              primary: true,
                              itemBuilder: (BuildContext context, int z) {
                                return GestureDetector(
                                  onTap: () {
                                    Get.to(
                                      () => PostComment(
                                        post: postsController.posts[z],
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: size.width,
                                    height: size.height * 0.58,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox.square(
                                          dimension: size.height * 0.013,
                                        ),
                                        PostUserHeader(
                                          size: size,
                                          post: postsController.posts[z],
                                          myPost: false,
                                        ),
                                        const SizedBox.square(dimension: 10),
                                        PostDetail(
                                          post: postsController.posts[z],
                                          size: size,
                                        ),
                                        const SizedBox.square(dimension: 5),
                                        Expanded(
                                          flex: 7,
                                          child: SizedBox(
                                            width: size.width,
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  width: double.infinity,
                                                  child: Visibility(
                                                    visible: postsController
                                                            .posts[z]
                                                            .images!
                                                            .length >
                                                        1,
                                                    replacement:
                                                        postsController.posts[z]
                                                                .images!.isEmpty
                                                            ? const SizedBox()
                                                            : Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  image:
                                                                      DecorationImage(
                                                                    image:
                                                                        CachedNetworkImageProvider(
                                                                      getImage(
                                                                        postsController
                                                                            .posts[z]
                                                                            .images!
                                                                            .first
                                                                            .imagePath!,
                                                                      ),
                                                                    ),
                                                                    colorFilter:
                                                                        ColorFilter
                                                                            .mode(
                                                                      Colors
                                                                          .black
                                                                          .withOpacity(
                                                                        0.2,
                                                                      ),
                                                                      BlendMode
                                                                          .darken,
                                                                    ),
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                    child: Swiper(
                                                      layout:
                                                          SwiperLayout.DEFAULT,
                                                      itemWidth: context.width,
                                                      itemCount: postsController
                                                          .posts[z]
                                                          .images!
                                                          .length,
                                                      physics:
                                                          const BouncingScrollPhysics(),
                                                      itemBuilder: (
                                                        BuildContext context,
                                                        int a,
                                                      ) {
                                                        return Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            image:
                                                                DecorationImage(
                                                              image:
                                                                  CachedNetworkImageProvider(
                                                                getImage(
                                                                  postsController
                                                                      .posts[z]
                                                                      .images![
                                                                          a]
                                                                      .imagePath!,
                                                                ),
                                                              ),
                                                              colorFilter:
                                                                  ColorFilter
                                                                      .mode(
                                                                Colors.black
                                                                    .withOpacity(
                                                                  0.2,
                                                                ),
                                                                BlendMode
                                                                    .darken,
                                                              ),
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                      autoplay: false,
                                                      onIndexChanged: (value) {
                                                        print(value);
                                                      },
                                                      loop: true,
                                                      pagination:
                                                          const SwiperPagination(
                                                        builder:
                                                            SwiperPagination
                                                                .rect,
                                                      ),
                                                      index: 2,
                                                      control: SwiperControl(
                                                        key: Key(
                                                          postsController
                                                              .posts[z].id!
                                                              .toString(),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Visibility(
                                                  visible: postsController
                                                          .posts[z].price !=
                                                      null,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                      8.0,
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.topRight,
                                                      child: Container(
                                                        height:
                                                            size.height * 0.035,
                                                        width: postsController
                                                                    .posts[z]
                                                                    .price !=
                                                                null
                                                            ? (postsController
                                                                        .posts[
                                                                            z]
                                                                        .price
                                                                        ?.length ??
                                                                    0) *
                                                                size.width *
                                                                0.022
                                                            : 0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                            15,
                                                          ),
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                          '${oCcy.format(
                                                            double.parse(
                                                              postsController
                                                                      .posts[z]
                                                                      .price ??
                                                                  '0',
                                                            ),
                                                          )} \$',
                                                          style: TextStyle(
                                                            fontSize:
                                                                size.height *
                                                                    0.012,
                                                            color: Colors.green,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                    16.0,
                                                  ),
                                                  child: Align(
                                                    alignment:
                                                        Alignment.bottomCenter,
                                                    child: Container(
                                                      height:
                                                          size.height * 0.04,
                                                      width: size.width * 0.8,
                                                      decoration:
                                                          const BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                            15,
                                                          ),
                                                          bottomRight:
                                                              Radius.circular(
                                                            15,
                                                          ),
                                                        ),
                                                      ),
                                                      alignment:
                                                          Alignment.center,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 6,
                                                        ),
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
                                                              dimension: 5,
                                                            ),
                                                            GestureDetector(
                                                              onTap: () {
                                                                Get.offAll(
                                                                  () =>
                                                                      CommentsPage(
                                                                    id: postsController
                                                                        .posts[
                                                                            z]
                                                                        .id!,
                                                                  ),
                                                                );
                                                              },
                                                              child: Icon(
                                                                FontAwesomeIcons
                                                                    .solidMessage,
                                                                color:
                                                                    const Color(
                                                                  0xff252B32,
                                                                ),
                                                                size:
                                                                    size.height *
                                                                        0.025,
                                                              ),
                                                            ),
                                                            const Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(
                                                                6.0,
                                                              ),
                                                              child:
                                                                  VerticalDivider(
                                                                color: Colors
                                                                    .black,
                                                                thickness: 2,
                                                              ),
                                                            ),
                                                            GestureDetector(
                                                              onTap: () {
                                                                tokenBox.get(
                                                                          tokenTag,
                                                                          defaultValue:
                                                                              null,
                                                                        ) ==
                                                                        null
                                                                    ? showDialogUser()
                                                                    : callNumber(
                                                                        postsController
                                                                            .posts[z]
                                                                            .user!
                                                                            .phone!,
                                                                      );
                                                              },
                                                              child: Icon(
                                                                FontAwesomeIcons
                                                                    .phone,
                                                                size:
                                                                    size.height *
                                                                        0.025,
                                                              ),
                                                            ),
                                                            const Padding(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(
                                                                6.0,
                                                              ),
                                                              child:
                                                                  VerticalDivider(
                                                                color: Colors
                                                                    .black,
                                                                thickness: 2,
                                                              ),
                                                            ),
                                                            GestureDetector(
                                                              onTap: () {
                                                                tokenBox.get(
                                                                          tokenTag,
                                                                          defaultValue:
                                                                              null,
                                                                        ) ==
                                                                        null
                                                                    ? showDialogUser()
                                                                    : Get.to(
                                                                        () =>
                                                                            ChatScreen(
                                                                          recipientId: postsController
                                                                              .posts[z]
                                                                              .userId!,
                                                                          name: postsController
                                                                              .posts[z]
                                                                              .user!
                                                                              .name!,
                                                                        ),
                                                                      );
                                                              },
                                                              child: Icon(
                                                                FontAwesomeIcons
                                                                    .solidCommentDots,
                                                                color:
                                                                    const Color(
                                                                  0xff252B32,
                                                                ),
                                                                size:
                                                                    size.height *
                                                                        0.025,
                                                              ),
                                                            ),
                                                            const SizedBox
                                                                .square(
                                                              dimension: 5,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (context, int index) {
                                return const SizedBox.square(dimension: 15);
                              },
                              itemCount: postsController.posts.length,
                            ),
                          ),
                          postsController.loadMore.value == true
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: secondaryColor,
                                  ),
                                )
                              : Container(),
                        ],
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
