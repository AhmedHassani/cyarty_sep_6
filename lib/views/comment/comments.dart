import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/comments_controller.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";

import "package:get/get.dart";
import "package:hive/hive.dart";

import "../widgets/custom_drawer.dart";

class CommentsPage extends StatefulWidget {
  const CommentsPage({
    super.key,
    required this.id,
  });

  final int id;

  @override
  State<CommentsPage> createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  Box tokenBox = Get.find<Box>(tag: tokenTag);

  final TextEditingController _commentController = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    CommentsController commentsController =
        Get.put(CommentsController(postId: widget.id));
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      drawer: const CustomDrawer(active: "Home"),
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
                        const DefaultAppBar(),
                        const SizedBox.square(dimension: 20),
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
                                        "assets/images/user.png",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox.square(dimension: 10),
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(comment.user!.name!),
                                          const SizedBox.square(dimension: 2),
                                          Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: const Color(0xffEFF3F8),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: Text(
                                              comment.content!,
                                              style:
                                                  const TextStyle(fontSize: 12),
                                            ),
                                          ),
                                          const SizedBox.square(dimension: 2),
                                          Row(
                                            children: [
                                              const Spacer(),
                                              Text(
                                                outputFormat.format(
                                                  DateTime.parse(
                                                    comment.commentedAt!,
                                                  ),
                                                ),
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        Form(
                          child: Container(
                            margin: const EdgeInsets.all(22.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xffEFF3F8),
                                      borderRadius: BorderRadius.circular(6.0),
                                    ),
                                    child: TextField(
                                      controller: _commentController,
                                      focusNode: _focusNode,
                                      decoration: InputDecoration(
                                        hintText: "Leave a comment".tr,
                                        hintStyle: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 13,
                                        ),
                                        border: InputBorder.none,
                                      ),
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
                                      tokenBox.get(
                                                tokenTag,
                                                defaultValue: null,
                                              ) ==
                                              null
                                          ? showDialogUser()
                                          : _commentController.text.isNotEmpty
                                              ? commentsController
                                                  .postComment(
                                                    _commentController.text,
                                                  )
                                                  .then(
                                                    (value) =>
                                                        _commentController
                                                            .text = "",
                                                  )
                                              : showError(
                                                  context: context,
                                                  message: "comment_empty".tr,
                                                );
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
