import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cyarty/config/constant.dart';
import 'package:cyarty/controller/my_post_controller.dart';
import 'package:cyarty/model/response/post.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class PostUserHeader extends StatelessWidget {
  const PostUserHeader({
    super.key,
    required this.myPost,
    required this.size,
    required this.post,
  });

  final bool myPost;
  final Size size;
  final Post post;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Padding(
        padding: EdgeInsets.all(size.height * 0.01),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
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
                  SizedBox.square(dimension: size.height * 0.015),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.service == null
                            ? post.user!.name!.toUpperCase()
                            : post.service!.name!.toUpperCase(),
                        style: TextStyle(
                          fontSize: size.height * 0.015,
                          color: Colors.grey,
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    if (myPost) {
                      showAdaptiveActionSheet(
                        context: context,
                        title: const Text('منشوراتي'),
                        androidBorderRadius: 30,
                        actions: <BottomSheetAction>[
                          BottomSheetAction(
                              title: const Text(
                                'حذف المنشور',
                                style: TextStyle(fontSize: 14),
                              ),
                              onPressed: (context) {
                                MyPostsController postsController =
                                    Get.put<MyPostsController>(
                                        MyPostsController());
                                postsController.deletePost(post.id!);
                              }),
                        ],
                        cancelAction: CancelAction(
                            title: const Text(
                                'Cancel')), // onPressed parameter is optional by default will dismiss the ActionSheet
                      );
                    }
                  },
                  child: Icon(
                    Icons.adaptive.more,
                    size: size.height * 0.025,
                  ),
                ),
                SizedBox.square(
                  dimension: size.height * 0.002,
                ),
                Container(
                  height: size.height * 0.03,
                  width: post.serviceType!.name!.length * size.width * 0.02,
                  padding: const EdgeInsets.only(
                    right: 6,
                    left: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffEFF3F8),
                    borderRadius: BorderRadius.circular(
                      15,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    post.serviceType!.name!,
                    style: TextStyle(
                        fontSize: size.height * 0.01,
                        color: const Color(0xff252B32)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
