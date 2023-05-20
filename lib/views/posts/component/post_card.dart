import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/posts_controller.dart';
import 'package:cyarty/model/response/post.dart';
import 'package:cyarty/views/chat/chat.dart';
import 'package:cyarty/views/comment/comments.dart';
import 'package:cyarty/views/comment/post_comment.dart';
import 'package:cyarty/views/posts/component/post_detail.dart';
import 'package:cyarty/views/posts/component/post_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper_plus/flutter_swiper_plus.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../../config/functions.dart';

class PostCard extends StatelessWidget {
  PostCard({
    Key? key,
    required this.postsController,
    required this.size,
    //required this.userResult,
  }) : super(key: key);

  final PostsController postsController;
  final Size size;

  CarouselController carouselController = CarouselController();

  //final UserResult userResult;
  final Box tokenBox = Get.find<Box>(tag: TOKEN);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        primary: true,
        itemBuilder: (context, int index) {
          Post post = postsController.posts[index];

          return Container(
            width: size.width,
            height: size.height * 0.58,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(size.height * 0.013),
                PostUserHeader(
                  size: size,
                  post: post,
                  myPost: false,
                ),
                const Gap(10),
                PostDetail(post: post, size: size),
                const Gap(5),
                Expanded(
                    flex: 7,
                    child: SizedBox(
                      width: size.width,
                      child: Stack(
                        fit: StackFit.passthrough,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: Visibility(
                              visible: post.images!.length > 1,
                              replacement: CachedNetworkImage(
                                imageUrl: getImage(
                                  post.images!.first.imagePath!,
                                ),
                                fit: BoxFit.cover,
                              ),
                              child: Swiper(
                                layout: SwiperLayout.DEFAULT,
                                itemWidth: context.width,
                                itemCount: post.images!.length,
                                physics: const BouncingScrollPhysics(),
                                controller: SwiperController(),
                                itemBuilder: (context, index) {
                                  print('ali $index ${post.images!.length}');
                                  return CachedNetworkImage(
                                    imageUrl: getImage(
                                      post.images![index].imagePath!,
                                    ),
                                    fit: BoxFit.cover,
                                  );
                                },
                                autoplay: false,
                                onIndexChanged: (value) {
                                  print(value);
                                },
                                loop: true,
                                pagination: const SwiperPagination(
                                    builder: SwiperPagination.rect),
                                control: SwiperControl(
                                  key: Key(post.id!.toString()),
                                ),
                              ),
                            ),
                            // ListView.builder(
                            //     scrollDirection: Axis.horizontal,
                            //     itemCount: post.images!.length,
                            //     itemBuilder: (context, index) {
                            //       int z = 0;
                            //       return SizedBox(
                            //         width: context.width,
                            //         child: Stack(
                            //           fit: StackFit.loose,
                            //           children: [
                            // CachedNetworkImage(
                            //   imageUrl: getImage(
                            //     post.images![z].imagePath!,
                            //   ),
                            //   height: constraint.maxHeight,
                            //   fit: BoxFit.cover,
                            // ),
                            //             Positioned(
                            //               top: 20,
                            //               left: 20,
                            //               child: Text(
                            //                 post.images!.length
                            //                     .toString(),
                            //                 style: TextStyle(
                            //                     fontSize: 33,
                            //                     color: Colors.black),
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       );
                            //     },
                            //   ),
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
                                height: size.height * 0.035,
                                width: post.price!.length * size.width * 0.022,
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
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                height: size.height * 0.04,
                                width: size.width * 0.8,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(15),
                                    bottomRight: Radius.circular(15),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const Gap(5),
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
                                          color: const Color(0xff252B32),
                                          size: size.height * 0.025,
                                        ),
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.all(6.0),
                                        child: VerticalDivider(
                                          color: Colors.black,
                                          thickness: 2,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          print(post.user!.phone);

                                          tokenBox.get(TOKEN,
                                                      defaultValue: null) ==
                                                  null
                                              ? showDialogUser()
                                              : callNumber(post.user!.phone!);
                                        },
                                        child: Icon(
                                          FontAwesomeIcons.phone,
                                          size: size.height * 0.025,
                                        ),
                                      ),
                                      const Padding(
                                        padding: EdgeInsets.all(6.0),
                                        child: VerticalDivider(
                                          color: Colors.black,
                                          thickness: 2,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          // tokenBox.get(TOKEN,
                                          //             defaultValue: null) ==
                                          //         null
                                          //     ? showDialogUser()
                                          //     : Get.to(
                                          //         () => ChatScreen(
                                          //             recipientId:
                                          //                 post.userId!,
                                          //             name:
                                          //                 post.user!.name!),
                                          //       );
                                        },
                                        child: Icon(
                                          FontAwesomeIcons.solidCommentDots,
                                          color: const Color(0xff252B32),
                                          size: size.height * 0.025,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          );
        },
        separatorBuilder: (context, int index) {
          return const Gap(15);
        },
        itemCount: postsController.posts.length,
      ),
    );
  }
}
