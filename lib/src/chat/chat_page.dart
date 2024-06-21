import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:image_picker/image_picker.dart";
import "package:intl/intl.dart";
import 'package:path/path.dart';

import "chat_repository.dart";

final DateFormat dateFormatDateTime = DateFormat("yyyy-MM-dd hh:mm a");

@RoutePage()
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
    final controller = useTextEditingController();
    final messageState = useAsyncSnapshot();
    final image = useState<XFile?>(null);

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final pagingController = usePagingController<MessageModel>(
      listen: (page) => ref.read(chatRepositoryProvider).getChatMessages(
            recipientId: recipientId,
            page: page,
            perPage: ApiClient.perPage,
          ),
    );

    final authentication = ref.watch(authenticationProvider);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: colorScheme.secondary,
        title: RowSeparated(
          separatorBuilder: (_) => const Gap(10),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                pagingController.refresh();
              },
              child: PagedListView<int, MessageModel>.separated(
                pagingController: pagingController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 16.0,
                ),
                reverse: true,
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 12);
                },
                builderDelegate: defaultPagedChildBuilderDelegate(
                  context,
                  noItemsFoundIndicatorBuilder: (context) {
                    return Center(
                      child: Text(l10n.noMessagesFound),
                    );
                  },
                  itemBuilder: (context, item, index) {
                    return MessageListTile(
                      data: item,
                      isCurrentUser: item.from.id == authentication?.id,
                    );
                  },
                ),
              ),
            ),
          ),
          Container(
            color: colorScheme.surfaceVariant,
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ).add(
              const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 16.0,
              ),
            ),
            child: ColumnSeparated(
              separatorBuilder: (_) => const Gap(16.0),
              mainAxisSize: MainAxisSize.min,
              children: [
                if (messageState.value.isLoading)
                  LinearProgressIndicator(
                    color: colorScheme.onSurface,
                  ),
                if (image.value != null)
                  RowSeparated(
                    separatorBuilder: (_) => const Gap(16.0),
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16.0),
                        child: Image.file(
                          File(image.value!.path),
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          basename(image.value!.path),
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
                RowSeparated(
                  separatorBuilder: (_) => const Gap(12),
                  children: [
                    IconButton(
                      onPressed: () {
                        checkAuthentication(
                          ref: ref,
                          authenticated: (authentication) {
                            showAdaptiveImagePicker(
                              context: context,
                              onFilePicked: image.update,
                            );
                          },
                          notAuthenticated: () {
                            showAuthenticationDialog(context: context);
                          },
                        );
                      },
                      icon: const Icon(FontAwesomeIcons.newspaper),
                    ),
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: InputDecoration(
                          labelText: l10n.sendAMessage,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        checkAuthentication(
                          ref: ref,
                          authenticated: (authentication) async {
                            final text = controller.text;
                            if (text.isNotEmpty) {
                              await messageState(
                                ref
                                    .read(chatRepositoryProvider)
                                    .sendTextMessage(
                                      MessageTextRequest(
                                        toUserId: recipientId,
                                        message: text,
                                      ),
                                    ),
                              );
                            } else if (image.value != null) {
                              await messageState(
                                ref
                                    .read(chatRepositoryProvider)
                                    .sendImageMessage(
                                      MessageImageRequest(
                                        toUserId: recipientId,
                                        image: image.value!,
                                      ),
                                    ),
                              );
                            }

                            messageState.value.whenOrNull(
                              data: (data) {
                                if (controller.text.isNotEmpty) {
                                  controller.clear();
                                }
                                if (image.value != null) {
                                  image.value = null;
                                }
                                pagingController.refresh();
                              },
                              error: (error, stackTrace) {
                                castDioException(
                                  error: error,
                                  stackTrace: stackTrace,
                                  apiError: (response) {
                                    showErrorMessage(
                                      context: context,
                                      message: response.userMessage,
                                    );
                                  },
                                  orElse: () {
                                    showErrorMessage(
                                      context: context,
                                      message: l10n.defaultErrorMessage,
                                    );
                                  },
                                );
                              },
                            );
                          },
                          notAuthenticated: () {
                            showAuthenticationDialog(context: context);
                          },
                        );
                      },
                      icon: Icon(
                        Icons.send,
                        color: colorScheme.secondary,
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
        isCurrentUser ? colorScheme.onSecondary : colorScheme.onSurface;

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

    return Align(
      alignment: alignment,
      child: FractionallySizedBox(
        widthFactor: 0.75,
        child: data.map(
          text: (value) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: ColumnSeparated(
                    separatorBuilder: (_) => const Gap(10),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.from.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: titleColor,
                        ),
                      ),
                      Text(
                        value.message,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                          color: bodyColor,
                        ),
                      ),
                    ],
                  ),
                ),
                createdAtWidget,
              ],
            );
          },
          image: (value) {
            return Column(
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
                        value.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                createdAtWidget,
              ],
            );
          },
          fallback: (value) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: const EdgeInsets.all(8.0),
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(context.l10n.unsupportedMessage),
                ),
                createdAtWidget,
              ],
            );
          },
        ),
      ),
    );
  }
}
