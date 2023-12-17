import "dart:io";

import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/controller/chat_controller.dart";
import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/src/authentication_guard.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:intl/intl.dart";
import "package:useful_hook/useful_hook.dart";

final DateFormat dateFormatDateTime = DateFormat("yyyy-MM-dd hh:mm a");

class ChatPage extends HookWidget {
  const ChatPage({
    super.key,
    required this.recipientId,
    required this.name,
  });

  final int recipientId;
  final String name;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final chatController = Get.put(ChatController(recipientId: recipientId));
    final colorScheme = Theme.of(context).colorScheme;
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: colorScheme.secondary,
        title: RowPadded(
          gap: 10,
          children: [
            Assets.images.user.image(
              height: 46,
              width: 46,
              fit: BoxFit.cover,
            ),
            Text(
              name,
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSecondary,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              primary: true,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: chatController.messages.length,
              itemBuilder: (BuildContext context, index) {
                Future.delayed(
                  const Duration(milliseconds: 500),
                  () {
                    Scrollable.ensureVisible(
                      context,
                      alignment: 1,
                      duration: const Duration(milliseconds: 100),
                    );
                  },
                );
                try {
                  Scrollable.ensureVisible(
                    context,
                    alignment: 0,
                    duration: const Duration(milliseconds: 500),
                  );
                } catch (e) {
                  print(e);
                }

                final message = chatController.messages[index];

                return recipientId == message.userFromID
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            child: message.contentType == "text"
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        constraints: BoxConstraints(
                                          minHeight: size.height * 0.1,
                                        ),
                                        width: size.width * 0.7,
                                        margin: const EdgeInsets.all(
                                          8,
                                        ),
                                        padding: const EdgeInsets.all(
                                          8,
                                        ),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              message.from!["name"],
                                              style: TextStyle(
                                                fontSize: size.height * 0.02,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .secondary,
                                              ),
                                            ),
                                            const SizedBox.square(
                                              dimension: 10,
                                            ),
                                            Text(
                                              message.message!,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Text(
                                          dateFormatDateTime.format(
                                            DateTime.parse(
                                              message.createdAt!,
                                            ),
                                          ),
                                          style: const TextStyle(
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
                                        height: size.height * 0.2,
                                        width: size.width * 0.6,
                                        child: FittedBox(
                                          fit: BoxFit.fill,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                            child: Image.network(
                                              getFullImageURL(
                                                message.mediaPath!,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Text(
                                          dateFormatDateTime.format(
                                            DateTime.parse(
                                              message.createdAt!,
                                            ),
                                          ),
                                          style: const TextStyle(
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
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Flexible(
                            child: message.contentType == "text"
                                ? Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Container(
                                        constraints: BoxConstraints(
                                          minHeight: size.height * 0.1,
                                        ),
                                        width: size.width * 0.7,
                                        margin: const EdgeInsets.all(
                                          8,
                                        ),
                                        padding: const EdgeInsets.all(
                                          8,
                                        ),
                                        decoration: const BoxDecoration(
                                          color: Color(0xffC2DAFF),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              message.from!["name"],
                                              style: TextStyle(
                                                fontSize: size.height * 0.018,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .secondary,
                                              ),
                                            ),
                                            const SizedBox.square(
                                              dimension: 10,
                                            ),
                                            Text(
                                              message.message!,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Text(
                                          message.createdAt!,
                                          style: const TextStyle(
                                            color: Colors.grey,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      SizedBox(
                                        height: size.height * 0.2,
                                        width: size.width * 0.6,
                                        child: FittedBox(
                                          fit: BoxFit.fill,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                            child: Image.network(
                                              getFullImageURL(
                                                message.mediaPath!,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Text(
                                          dateFormatDateTime.format(
                                            DateTime.parse(
                                              message.createdAt!,
                                            ),
                                          ),
                                          style: const TextStyle(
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
        ],
      ),
      bottomNavigationBar: Container(
        height: 100,
        color: colorScheme.surfaceVariant,
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: RowPadded(
          gap: 12,
          children: [
            IconButton(
              onPressed: () {
                runIfAuthenticated(
                  context: context,
                  ignoreAuthentication: kDebugMode,
                  () {
                    showAdaptiveActionSheet(
                      context: context,
                      title: Text(l10n.shareImage),
                      androidBorderRadius: 30,
                      actions: <BottomSheetAction>[
                        BottomSheetAction(
                          title: Text(
                            l10n.gallery,
                            style: const TextStyle(fontSize: 14),
                          ),
                          onPressed: (context) {
                            chatController.uploadGallery();
                          },
                        ),
                        BottomSheetAction(
                          title: Text(
                            l10n.takePicture,
                            style: const TextStyle(fontSize: 14),
                          ),
                          onPressed: (context) {
                            chatController.uploadCamera();
                          },
                        ),
                      ],
                      cancelAction: CancelAction(
                        title: Text(l10n.cancel),
                      ),
                    );
                  },
                );
              },
              icon: const Icon(FontAwesomeIcons.newspaper),
            ),
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: l10n.sendAMessage,
                ),
              ),
            ),
            IconButton(
              onPressed: () {
                runIfAuthenticated(
                  context: context,
                  () async {
                    final text = controller.text;
                    if (text.isNotEmpty) {
                      final result = await chatController.sendMessage(text);
                      if (result) controller.clear();
                    } else if (chatController.image.value.path.isNotEmpty) {
                      final result = await chatController.sendFileMessage();
                      if (result) chatController.image.value = File("");
                    }
                  },
                );
              },
              icon: Icon(
                Icons.send,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
