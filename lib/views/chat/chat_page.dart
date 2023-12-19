import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/chat_controller.dart";
import "package:cyarty/model/response/message_model.dart";
import "package:cyarty/repository/chat_repository.dart";
import "package:cyarty/views/chat/image_picker.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:intl/intl.dart";

final DateFormat dateFormatDateTime = DateFormat("yyyy-MM-dd hh:mm a");

class ChatPage extends HookConsumerWidget {
  const ChatPage({
    super.key,
    required this.recipientId,
    required this.name,
  });

  final int recipientId;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatController = Get.put(ChatController(recipientId: recipientId));

    final controller = useTextEditingController();
    final image = useState<XFile?>(null);

    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    final pagingController = usePagingController<MessageModel>(
      listen: (page) async => PaginationModel(
        data: await ChatRepository2.instance.getAll(userId: recipientId),
      ),
    );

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
      body: RefreshIndicator(
        onRefresh: () async {
          pagingController.refresh();
        },
        child: PagedListView<int, MessageModel>.separated(
          pagingController: pagingController,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 12);
          },
          builderDelegate: defaultPagedChildBuilderDelegate(
            context,
            itemBuilder: (context, item, index) {
              return MessageListTile(
                data: item,
                isCurrentUser: recipientId == item.from.id,
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: colorScheme.surfaceVariant,
        padding: const EdgeInsets.symmetric(
          horizontal: 12.0,
          vertical: 16.0,
        ),
        child: ColumnPadded(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image.value != null)
              RowPadded(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Image.file(
                      image.value!.toFile(),
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      image.value!.path,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      image.value = null;
                    },
                    icon: Icon(
                      Icons.close,
                      color: colorScheme.error,
                    ),
                  ),
                ],
              ),
            RowPadded(
              gap: 12,
              children: [
                IconButton(
                  onPressed: () {
                    ifAuthenticated(
                      ref: ref,
                      authenticated: (authentication) {
                        showAdaptiveImagePicker(
                          context: context,
                          onFilePicked: image.update,
                        );
                      },
                      notAuthenticated: () {},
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
                    ifAuthenticated(
                      ref: ref,
                      authenticated: (authentication) async {
                        final text = controller.text;
                        if (text.isNotEmpty) {
                          final result = await chatController.sendMessage(
                            text,
                          );
                          if (result) controller.clear();
                        } else if (chatController.image.value.path.isNotEmpty) {
                          final result = await chatController.sendFileMessage();
                          if (result) chatController.image.value = File("");
                        }
                      },
                      notAuthenticated: () {},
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
