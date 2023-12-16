import "package:cyarty/config/constant.dart";
import "package:cyarty/config/functions.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/gen/assets.gen.dart";
import "package:cyarty/l10n/extension.dart";
import "package:cyarty/model/response/comments.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:cyarty/repository/comments_repository.dart";
import "package:cyarty/views/posts/authentication_guard.dart";
import "package:cyarty/views/widgets/top_bar.dart";
import "package:flutter/material.dart";
import "package:flutter_hooks/flutter_hooks.dart";
import "package:useful_hook/useful_hook.dart";

import "../widgets/custom_drawer.dart";

class CommentsPage extends HookWidget {
  const CommentsPage({
    super.key,
    required this.id,
  });

  final ID id;

  @override
  Widget build(BuildContext context) {
    final state = useAsyncState();
    final controller = useTextEditingController();
    final focusNode = useFocusNode();

    final colorScheme = Theme.of(context).colorScheme;
    final comments = <CommentModel>[
      CommentModel(
        id: id,
        content: "This is a comment",
        commentedAt: DateTime.now(),
        user: CommentUserModel(
          id: 1,
          name: "Haider",
          userType: UserType.vendor,
          images: [],
        ),
      ),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: const DefaultAppBar(),
      drawer: const CustomDrawer(active: "Home"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: comments.length,
              itemBuilder: (context, index) {
                final comment = comments[index];

                return CommentListTile(comment: comment);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 24.0,
            ),
            child: RowPadded(
              gap: 12,
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    decoration: InputDecoration(
                      hintText: context.l10n.leaveAComment,
                      hintStyle: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                InkWell(
                  child: Icon(
                    Icons.send,
                    size: 32,
                    color: colorScheme.secondary,
                  ),
                  onTap: () async {
                    if (controller.text.isEmpty) {
                      return showError(
                        context: context,
                        message: context.l10n.commentEmpty,
                      );
                    }
                    runIfAuthenticated(
                      context: context,
                      () async {
                        await state(
                          CommentsRepository.instance.add(
                            postID: id,
                            content: controller.text,
                          ),
                        );

                        state.value.whenOrNull(
                          data: (data) {
                            controller.clear();
                          },
                          error: (error, stackTrace) {
                            castDioException(
                              error: error,
                              stackTrace: stackTrace,
                              apiError: (response) {
                                showError(
                                  context: context,
                                  message: response.userMessage,
                                );
                              },
                              orElse: () {
                                showError(
                                  context: context,
                                  message: context.l10n.defaultErrorMessage,
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CommentListTile extends StatelessWidget {
  const CommentListTile({
    super.key,
    required this.comment,
  });

  final CommentModel comment;
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return RowPadded(
      gap: 12,
      children: [
        Assets.images.user.image(
          width: 36,
          height: 36,
          fit: BoxFit.cover,
        ),
        Expanded(
          child: ColumnPadded(
            gap: 4,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(comment.user!.name!),
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(6.0),
                ),
                child: Text(
                  comment.content!,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Text(
                  dateFormatYMD.format(comment.commentedAt),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
