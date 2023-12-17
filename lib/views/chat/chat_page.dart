import "dart:io";

import "package:adaptive_action_sheet/adaptive_action_sheet.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/controller/chat_controller.dart";
import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/response/message_model.dart";
import "package:cyarty/src/authentication_guard.dart";
import "package:faker/faker.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";
import "package:intl/intl.dart";
import "package:useful_hook/useful_hook.dart";

final DateFormat dateFormatDateTime = DateFormat("yyyy-MM-dd hh:mm a");

final getMessages = List.generate(
  10,
  (index) {
    final user1 = MessageUserModel(
      id: 2,
      name: "User 2",
    );
    final user2 = MessageUserModel(
      id: 1,
      name: "Admin",
    );
    final MessageUserModel from;
    final MessageUserModel to;
    if (random.boolean()) {
      from = user1;
      to = user2;
    } else {
      from = user2;
      to = user1;
    }
    return MessageModel(
      id: index,
      userFromId: from.id,
      userToId: to.id,
      roomId: index,
      contentType: index % 2 == 0 ? MessageType.text : MessageType.image,
      message: faker.lorem.sentence(),
      mediaPath: index % 2 == 0 ? null : faker.image.image(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      from: from,
      to: to,
    );
  },
);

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
    final chatController = Get.put(ChatController(recipientId: recipientId));
    final messages = getMessages;

    final controller = useTextEditingController();
    final imageState = useAsyncState<File>();

    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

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
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: messages.length,
              itemBuilder: (BuildContext context, index) {
                final message = messages[index];

                return MessageListTile(
                  data: message,
                  isCurrentUser: recipientId == message.from.id,
                );
              },
            ),
          ),
          Container(
            color: colorScheme.surfaceVariant,
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 16.0,
            ),
            child: ColumnPadded(
              children: [
                imageState.value.when(
                  idle: SizedBox.shrink,
                  data: (data) => RowPadded(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16.0),
                        child: Image.file(
                          data,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          data.path,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          imageState.value = const AsyncSnapshot.nothing();
                        },
                        icon: Icon(
                          Icons.close,
                          color: colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                  error: (error, stackTrace) {
                    return const SizedBox.shrink();
                  },
                  loading: LinearProgressIndicator.new,
                ),
                RowPadded(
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
                              actions: [
                                BottomSheetAction(
                                  title: Text(
                                    l10n.gallery,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  onPressed: (context) async {
                                    await imageState(() async {
                                      final imageSource =
                                          await ImagePicker().pickImage(
                                        source: ImageSource.gallery,
                                      );

                                      if (imageSource == null) {
                                        throw Exception("Image source is null");
                                      }

                                      return File(imageSource.path);
                                    }());

                                    imageState.value.whenOrNull(
                                      data: (data) {
                                        Get.back();
                                      },
                                      error: (error, stackTrace) {
                                        showError(
                                          context: context,
                                          message:
                                              context.l10n.defaultErrorMessage,
                                        );
                                      },
                                    );
                                  },
                                ),
                                BottomSheetAction(
                                  title: Text(
                                    l10n.takePicture,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  onPressed: (context) async {
                                    await imageState(() async {
                                      final imageSource =
                                          await ImagePicker().pickImage(
                                        source: ImageSource.camera,
                                      );
                                      if (imageSource == null) {
                                        throw Exception("Image source is null");
                                      }

                                      return File(imageSource.path);
                                    }());

                                    imageState.value.whenOrNull(
                                      data: (data) {
                                        Get.back();
                                      },
                                      error: (error, stackTrace) {
                                        showError(
                                          context: context,
                                          message:
                                              context.l10n.defaultErrorMessage,
                                        );
                                      },
                                    );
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
                              final result =
                                  await chatController.sendMessage(text);
                              if (result) controller.clear();
                            } else if (chatController
                                .image.value.path.isNotEmpty) {
                              final result =
                                  await chatController.sendFileMessage();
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MessageListTile extends StatelessWidget {
  const MessageListTile({
    super.key,
    required this.data,
    required this.isCurrentUser,
  });

  final MessageModel data;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final alignment =
        isCurrentUser ? Alignment.centerRight : Alignment.centerLeft;

    final backgroundColor =
        isCurrentUser ? colorScheme.secondary : colorScheme.surface;

    final titleColor =
        isCurrentUser ? colorScheme.onSecondary : colorScheme.secondary;

    final bodyColor =
        isCurrentUser ? colorScheme.onSurface : colorScheme.onSurface;

    final createdAtWidget = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        dateFormatDateTime.format(data.createdAt),
        style: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: 12,
        ),
      ),
    );

    switch (data.contentType) {
      case MessageType.text:
        return Align(
          alignment: alignment,
          child: FractionallySizedBox(
            widthFactor: 0.75,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: ColumnPadded(
                    gap: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.from.name,
                        style: TextStyle(
                          fontSize: 16,
                          color: titleColor,
                        ),
                      ),
                      Text(
                        data.message,
                        style: TextStyle(
                          fontSize: 15,
                          color: bodyColor,
                        ),
                      ),
                    ],
                  ),
                ),
                createdAtWidget,
              ],
            ),
          ),
        );
      default:
        return Align(
          alignment: alignment,
          child: FractionallySizedBox(
            widthFactor: 0.75,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4.0),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.network(
                        data.mediaPath!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                createdAtWidget,
              ],
            ),
          ),
        );
    }
  }
}
