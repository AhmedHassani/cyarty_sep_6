import "dart:io";

import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/room_chat_controller.dart";
import "package:cyarty/model/response/message.dart";
import "package:cyarty/model/response/room.dart";
import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";

import "package:get/get.dart";
import "package:intl/intl.dart";

class RoomChatPage extends StatefulWidget {
  final Room room;

  const RoomChatPage({super.key, required this.room});

  @override
  State<RoomChatPage> createState() => _RoomChatPageState();
}

class _RoomChatPageState extends State<RoomChatPage> {
  TextEditingController messageTextEditingController = TextEditingController();

  final f = DateFormat("yyyy-MM-dd hh:mm a");

  @override
  Widget build(BuildContext context) {
    RoomChatController roomChatController =
        Get.put<RoomChatController>(RoomChatController(widget.room));
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      resizeToAvoidBottomInset: false,
      body: Obx(
        () => roomChatController.loading.value
            ? const Center(
                child: CircularProgressIndicator(color: secondaryColor),
              )
            : SingleChildScrollView(
                primary: false,
                controller: roomChatController.scrollController,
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
                                      widget.room.userName,
                                      style: const TextStyle(
                                        fontSize: 12,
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
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 26,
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
                              itemCount: roomChatController.messages.length,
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
                                    roomChatController.messages[index];
                                // return Container(
                                //   child: Text(
                                //       '${room.user_from_id} ${message.user_from_id}'),
                                // );

                                return widget.room.userID == message.userFromID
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
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 15,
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
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 15,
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
                    showAdaptiveActionSheet(
                      context: context,
                      title: const Text("share Image"),
                      androidBorderRadius: 30,
                      actions: <BottomSheetAction>[
                        BottomSheetAction(
                          title: const Text(
                            "Gallery",
                            style: TextStyle(fontSize: 14),
                          ),
                          onPressed: (context) {
                            roomChatController
                                .uploadImage(context)
                                .then((value) {
                              Get.back();
                            });
                          },
                        ),
                        BottomSheetAction(
                          title: const Text(
                            "Take Picture",
                            style: TextStyle(fontSize: 14),
                          ),
                          onPressed: (context) {
                            roomChatController
                                .uploadImage2(context)
                                .then((value) {
                              Get.back();
                            });
                          },
                        ),
                      ],
                      cancelAction: CancelAction(
                        title: const Text(
                          "Cancel",
                        ),
                      ), // onPressed parameter is optional by default will dismiss the ActionSheet
                    );
                  },
                  child: const Icon(
                    FontAwesomeIcons.newspaper,
                  ),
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
                      controller: messageTextEditingController,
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
                  onTap: () async {
                    if (messageTextEditingController.text.isNotEmpty) {
                      bool success = await roomChatController
                          .sendMessage(messageTextEditingController.text);
                      if (success) {
                        messageTextEditingController.clear();
                      }
                    } else if (roomChatController.image.value.path.isNotEmpty) {
                      bool success = await roomChatController.sendFileMessage();
                      if (success) {
                        roomChatController.image.value = File("");
                      }
                    }
                  },
                  child: const Icon(
                    size: 32,
                    Icons.send,
                    color: Color(0xff004ABC),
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
