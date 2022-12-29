import 'package:cyarty/config/constant.dart';
import 'package:cyarty/config/functions.dart';
import 'package:cyarty/controller/comments_controller.dart';
import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CommentsPage extends StatelessWidget {
  final int id;
  TextEditingController _commentController = TextEditingController();
  FocusNode _focusNode = FocusNode();

  CommentsPage({super.key, required this.id});
  @override
  Widget build(BuildContext context) {
    CommentsController commentsController =
        Get.put(CommentsController(postId: id));
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      drawer: CustomDrawer(active: 'Home'),
      body: SafeArea(
        child: Obx(
          () => commentsController.isLoading.value
              ? const Center(
                  child: CircularProgressIndicator(color: secondaryColor),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: size.height,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TopBar(),
                        Gap(20),
                        Expanded(
                          child: SizedBox(
                            width: size.width * 0.95,
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: commentsController.comments.length,
                              itemBuilder: (context, index) {
                                final comment =
                                    commentsController.comments[index];

                                return Row(
                                  children: [
                                    SizedBox(
                                      width: 35,
                                      height: 35,
                                      child: Image.asset(
                                        'assets/images/user.png',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Gap(10),
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(comment.user!.name!),
                                          const Gap(2),
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                                color: const Color(0xffEFF3F8),
                                                borderRadius:
                                                    BorderRadius.circular(5)),
                                            child: Text(
                                              comment.content!,
                                              style: TextStyle(fontSize: 12),
                                            ),
                                          ),
                                          Gap(2),
                                          Row(
                                            children: [
                                              Spacer(),
                                              Text(
                                                outputFormat.format(
                                                  DateTime.parse(
                                                      comment.commentedAt!),
                                                ),
                                                style: TextStyle(fontSize: 11),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        Form(
                          child: Container(
                            margin: EdgeInsets.all(22.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 6),
                                    decoration: BoxDecoration(
                                      color: Color(0xffEFF3F8),
                                      borderRadius: BorderRadius.circular(6.0),
                                    ),
                                    child: TextField(
                                      controller: _commentController,
                                      focusNode: _focusNode,
                                      decoration: InputDecoration(
                                          hintText: "Leave a comment".tr,
                                          hintStyle: const TextStyle(
                                              color: Colors.grey, fontSize: 13),
                                          border: InputBorder.none),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    child: const Icon(
                                      Icons.send,
                                      color: secondaryColor,
                                      size: 32,
                                    ),
                                    onTap: () async {
                                      if (_commentController.text.isNotEmpty) {
                                        commentsController
                                            .postComment(
                                                _commentController.text)
                                            .then((value) =>
                                                _commentController.text = '');
                                      } else {
                                        showError('comment_empty'.tr);
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
