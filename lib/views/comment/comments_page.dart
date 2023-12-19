import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/id.dart';
import 'package:cyarty/api/models/requests/comment_add.dart';
import 'package:cyarty/api/models/responses/comment_model.dart';
import "package:cyarty/repository/comments_repository.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

class CommentsPage extends HookConsumerWidget {
  const CommentsPage({
    super.key,
    required this.id,
  });

  final ID id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState<ApiDataResponse<CommentAddResponse>>();
    final controller = useTextEditingController();
    final focusNode = useFocusNode();

    final pagingController = usePagingController<CommentModel>(
      listen: (page) async => PaginationModel(
        data: await CommentsRepository.instance.getAll(postID: id),
      ),
    );

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: const DefaultAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                pagingController.refresh();
              },
              child: PagedListView<int, CommentModel>.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 12.0,
                ),
                pagingController: pagingController,
                builderDelegate: defaultPagedChildBuilderDelegate(
                  context,
                  itemBuilder: (context, item, index) {
                    return CommentListTile(comment: item);
                  },
                ),
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 12);
                },
              ),
            ),
          ),
          if (state.value.isLoading)
            LinearProgressIndicator(color: colorScheme.secondary),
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
                    maxLines: 4,
                    minLines: 1,
                    style: const TextStyle(fontSize: 12),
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
                      showErrorMessage(
                        context: context,
                        message: context.l10n.commentEmpty,
                      );
                      return;
                    }
                    ifAuthenticated(
                      ref: ref,
                      authenticated: (authentication) async {
                        await state(
                          CommentsRepository.instance.add(
                            postID: id,
                            body: CommentAddRequest(
                              content: controller.text,
                            ),
                          ),
                        );

                        state.value.whenOrNull(
                          data: (data) {
                            controller.clear();
                            pagingController.refresh();
                            focusNode.unfocus();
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
                                  message: context.l10n.defaultErrorMessage,
                                );
                              },
                            );
                          },
                        );
                      },
                      notAuthenticated: () {},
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
