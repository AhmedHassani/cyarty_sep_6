import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/chat/chat_repository.dart';
import "package:cyarty/widgets/flex_separated.dart";
import "package:flutter_async_hook/flutter_async_hook.dart";
import "package:flutter_easyloading/flutter_easyloading.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:gap/gap.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";

@RoutePage()
class RoomsPage extends HookConsumerWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    final deleteState = useAsyncSnapshot();

    final pagingController = usePagingController<RoomModel>(
      listen: (page) async => PaginationModel.list(
        data: await ref.read(chatRepositoryProvider).getAllRooms(),
      ),
    );

    return Scaffold(
      // drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(
        showMessages: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: RefreshIndicator(
          onRefresh: () async {
            pagingController.refresh();
          },
          child: ColumnSeparated(
            separatorBuilder: (_) => const Gap(16.0),
            children: [
              Expanded(
                child: PagedListView<int, RoomModel>.separated(
                  pagingController: pagingController,
                  builderDelegate: defaultPagedChildBuilderDelegate(
                    context,
                    itemBuilder: (context, item, index) {
                      return RoomListTile(
                        room: item,
                        onDeletePressed: deleteState.value.isLoading
                            ? null
                            : () async {
                                EasyLoading.show();
                                context.router.popForced();
                                await deleteState(
                                  ref
                                      .read(chatRepositoryProvider)
                                      .deleteRoom(id: item.roomId),
                                );

                                EasyLoading.dismiss();

                                deleteState.value.whenOrNull(
                                  data: (data) {
                                    showSuccessMessage(
                                      context: context,
                                      message: l10n.roomDeletedSuccessfully,
                                    );

                                    pagingController.refresh();
                                  },
                                  error: (error, stackTrace) =>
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
                                  ),
                                );
                              },
                      );
                    },
                  ),
                  separatorBuilder: (context, index) {
                    return const SizedBox.square(dimension: 8);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RoomListTile extends StatelessWidget {
  const RoomListTile({
    super.key,
    required this.room,
    required this.onDeletePressed,
  });

  final RoomModel room;
  final VoidCallback? onDeletePressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final borderRadius = BorderRadius.circular(8);

    return Card(
      margin: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      elevation: 0,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onDeletePressed == null
            ? null
            : () {
                context.router.push(
                  ChatRoute(
                    recipientId: room.userId,
                    name: room.userName,
                  ),
                );
              },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: RowSeparated(
            separatorBuilder: (_) => const Gap(16.0),
            children: [
              Assets.images.user.image(height: 64, width: 64),
              Expanded(
                child: Text(
                  room.userName,
                  style: TextStyle(
                    fontSize: 16,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              IconButton(
                onPressed: onDeletePressed == null
                    ? null
                    : () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text(
                                l10n.deleteRoom,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              content: Text(
                                l10n.deleteConfirmationMessage,
                                style: const TextStyle(fontSize: 16),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: context.router.popForced,
                                  child: Text(l10n.no),
                                ),
                                FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: colorScheme.secondary,
                                    foregroundColor: colorScheme.onSecondary,
                                  ),
                                  onPressed: onDeletePressed,
                                  child: Text(l10n.yes),
                                ),
                              ],
                            );
                          },
                        );
                      },
                icon: const Icon(
                  size: 18,
                  FontAwesomeIcons.trash,
                  color: Colors.redAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
