import "dart:io";

import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/chat_controller.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/response/message.dart";
import "package:cyarty/views/posts/authentication_guard.dart";
import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:hive/hive.dart";
import "package:intl/intl.dart";

class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.recipientId,
    required this.name,
  });

  final int recipientId;
  final String name;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController controller = TextEditingController();

  final f = DateFormat("yyyy-MM-dd hh:mm a");

  Box tokenBox = Get.find<Box>(tag: tokenTag);

  @override
  Widget build(BuildContext context) {
    final chatController = Get.put<ChatController>(
      ChatController(recipientId: widget.recipientId),
    );
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      resizeToAvoidBottomInset: false,
      body: Obx(
        () => chatController.loading.value
            ? const Center(
                child: CircularProgressIndicator(color: secondaryColor),
              )
            : SingleChildScrollView(
                primary: false,
                controller: chatController.scrollController,
                child: SafeArea(
                  child: SizedBox(
                    width: size.width,
                    child: Column(
                      children: [
                        Container(
                          height: size.height * 0.08,
                          width: size.width,
                          decoration: const BoxDecoration(
                            color: Color(
                              0xff004ABC,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/user.png",
                                    ),
                                    const SizedBox.square(
                                      dimension: 10,
                                    ),
                                    Text(
                                      widget.name,
                                      style: TextStyle(
                                        fontSize: size.height * 0.015,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  Get.back();
                                },
                                icon: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: size.height * 0.025,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox.square(dimension: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: size.width,
                            child: ListView.builder(
                              primary: true,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: chatController.messages.length,
                              itemBuilder: (BuildContext context, index) {
                                Future.delayed(
                                    const Duration(milliseconds: 500), () {
                                  Scrollable.ensureVisible(
                                    context,
                                    alignment: 1,
                                    duration: const Duration(milliseconds: 100),
                                  );
                                });
                                try {
                                  Scrollable.ensureVisible(
                                    context,
                                    alignment: 0,
                                    duration: const Duration(milliseconds: 500),
                                  );
                                } catch (e) {
                                  print(e);
                                }

                                Message message =
                                    chatController.messages[index];
                                // return Container(
                                //   child: Text(
                                //       '${room.user_from_id} ${message.user_from_id}'),
                                // );

                                return widget.recipientId == message.userFromID
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Flexible(
                                            child: message.contentType == "text"
                                                ? Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Container(
                                                        constraints:
                                                            BoxConstraints(
                                                          minHeight:
                                                              size.height * 0.1,
                                                        ),
                                                        width: size.width * 0.7,
                                                        margin: const EdgeInsets
                                                            .all(
                                                          8,
                                                        ),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(
                                                          8,
                                                        ),
                                                        decoration:
                                                            const BoxDecoration(
                                                          color: Colors.white,
                                                        ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              message.from![
                                                                  "name"],
                                                              style: TextStyle(
                                                                fontSize:
                                                                    size.height *
                                                                        0.02,
                                                                color:
                                                                    secondaryColor,
                                                              ),
                                                            ),
                                                            const SizedBox
                                                                .square(
                                                              dimension: 10,
                                                            ),
                                                            Text(
                                                              message.message!,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 8.0,
                                                        ),
                                                        child: Text(
                                                          f.format(
                                                            DateTime.parse(
                                                              message
                                                                  .createdAt!,
                                                            ),
                                                          ),
                                                          style:
                                                              const TextStyle(
                                                            color: Colors.grey,
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                : Column(
                                                    children: [
                                                      SizedBox(
                                                        height:
                                                            size.height * 0.2,
                                                        width: size.width * 0.6,
                                                        child: FittedBox(
                                                          fit: BoxFit.fill,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                              15,
                                                            ),
                                                            child:
                                                                Image.network(
                                                              getFullImageURL(
                                                                message
                                                                    .mediaPath!,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 8.0,
                                                        ),
                                                        child: Text(
                                                          f.format(
                                                            DateTime.parse(
                                                              message
                                                                  .createdAt!,
                                                            ),
                                                          ),
                                                          style:
                                                              const TextStyle(
                                                            color: Colors.grey,
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                          ),
                                        ],
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Flexible(
                                            child: message.contentType == "text"
                                                ? Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Container(
                                                        constraints:
                                                            BoxConstraints(
                                                          minHeight:
                                                              size.height * 0.1,
                                                        ),
                                                        width: size.width * 0.7,
                                                        margin: const EdgeInsets
                                                            .all(
                                                          8,
                                                        ),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(
                                                          8,
                                                        ),
                                                        decoration:
                                                            const BoxDecoration(
                                                          color:
                                                              Color(0xffC2DAFF),
                                                        ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              message.from![
                                                                  "name"],
                                                              style: TextStyle(
                                                                fontSize:
                                                                    size.height *
                                                                        0.018,
                                                                color:
                                                                    secondaryColor,
                                                              ),
                                                            ),
                                                            const SizedBox
                                                                .square(
                                                              dimension: 10,
                                                            ),
                                                            Text(
                                                              message.message!,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 8.0,
                                                        ),
                                                        child: Text(
                                                          message.createdAt!,
                                                          style:
                                                              const TextStyle(
                                                            color: Colors.grey,
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                : Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      SizedBox(
                                                        height:
                                                            size.height * 0.2,
                                                        width: size.width * 0.6,
                                                        child: FittedBox(
                                                          fit: BoxFit.fill,
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                              15,
                                                            ),
                                                            child:
                                                                Image.network(
                                                              getFullImageURL(
                                                                message
                                                                    .mediaPath!,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 8.0,
                                                        ),
                                                        child: Text(
                                                          f.format(
                                                            DateTime.parse(
                                                              message
                                                                  .createdAt!,
                                                            ),
                                                          ),
                                                          style:
                                                              const TextStyle(
                                                            color: Colors.grey,
                                                            fontSize: 13,
                                                          ),
                                                        ),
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
                      ],
                    ),
                  ),
                ),
              ),
      ),
      bottomNavigationBar: Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: Container(
          height: size.height * 0.12,
          decoration: const BoxDecoration(
            color: Color(
              0xffEFF3F8,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    runIfAuthenticated(
                      context: context,
                      () {
                        showAdaptiveActionSheet(
                          context: context,
                          title: const Text("Share Image"),
                          androidBorderRadius: 30,
                          actions: <BottomSheetAction>[
                            BottomSheetAction(
                              title: const Text(
                                "Gallery",
                                style: TextStyle(fontSize: 14),
                              ),
                              onPressed: (context) {
                                chatController.uploadImage();
                              },
                            ),
                            BottomSheetAction(
                              title: const Text(
                                "Take Picture",
                                style: TextStyle(fontSize: 14),
                              ),
                              onPressed: (context) {
                                chatController.uploadImage2();
                              },
                            ),
                          ],
                          cancelAction: CancelAction(
                            title: Text(
                              context.l10n.cancel,
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: const Icon(FontAwesomeIcons.newspaper),
                ),
              ),
              Expanded(
                flex: 4,
                child: SizedBox(
                  height: size.height * 0.05,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        15,
                      ),
                      color: Colors.white,
                    ),
                    child: TextFormField(
                      controller: controller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Send a message".tr,
                        hintStyle: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    runIfAuthenticated(
                      context: context,
                      () async {
                        if (controller.text.isNotEmpty) {
                          final success = await chatController.sendMessage(
                            controller.text,
                          );
                          if (success) controller.clear();
                        } else if (chatController.image.value.path.isNotEmpty) {
                          final success =
                              await chatController.sendFileMessage();
                          if (success) {
                            chatController.image.value = File("");
                          }
                        }
                      },
                    );
                  },
                  child: Icon(
                    size: size.height * 0.04,
                    Icons.send,
                    color: secondaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
