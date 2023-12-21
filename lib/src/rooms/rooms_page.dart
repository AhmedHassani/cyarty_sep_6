import "package:cyarty/common_lib.dart";
import "package:cyarty/src/chat/chat_page.dart";
import 'package:cyarty/src/chat/chat_repository.dart';
import "package:cyarty/src/posts/post_list_tile.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:quickalert/quickalert.dart";

class RoomsPage extends HookConsumerWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState();

    final controller = useTextEditingController();

    final pagingController = usePagingController<RoomModel>(
      listen: (page) async => PaginationModel.list(
        data: await ref.read(chatRepositoryProvider).getAllRooms(),
      ),
    );

    return Scaffold(
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: RefreshIndicator(
          onRefresh: () async {
            pagingController.refresh();
          },
          child: ColumnPadded(
            children: [
              SearchField(
                controller: controller,
                onClearPressed: () {},
                onSearchPressed: () {},
              ),
              Expanded(
                child: PagedListView<int, RoomModel>.separated(
                  pagingController: pagingController,
                  builderDelegate: defaultPagedChildBuilderDelegate(
                    context,
                    itemBuilder: (context, item, index) {
                      return RoomListTile(
                        room: item,
                        onDeletePressed: () async {
                          await state(
                            ref.read(chatRepositoryProvider).deleteRoom(
                                  id: item.roomId,
                                ),
                          );

                          Navigator.of(context).pop();

                          state.value.whenOrNull(
                            data: (data) {
                              QuickAlert.show(
                                context: context,
                                type: QuickAlertType.success,
                                title: "",
                                text: context.l10n.roomDeletedSuccessfully,
                              );
                              pagingController.refresh();
                            },
                            error: (error, stackTrace) => castDioException(
                              error: error,
                              stackTrace: stackTrace,
                              apiError: (response) => QuickAlert.show(
                                context: context,
                                type: QuickAlertType.error,
                                title: "",
                                text: response.userMessage,
                              ),
                              orElse: () => QuickAlert.show(
                                context: context,
                                type: QuickAlertType.error,
                                title: "",
                                text: context.l10n.defaultErrorMessage,
                              ),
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
  final VoidCallback onDeletePressed;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(8);
    return Card(
      margin: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      elevation: 0,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: () {
          Navigator.of(context).pushRoute(
            ChatPage(
              recipientId: room.userId,
              name: room.userName,
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: RowPadded(
            children: [
              Assets.images.user.image(height: 64, width: 64),
              Expanded(
                child: Text(
                  room.userName,
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  QuickAlert.show(
                    context: context,
                    type: QuickAlertType.confirm,
                    title: "",
                    text: context.l10n.deleteRoom,
                    confirmBtnText: context.l10n.yes,
                    cancelBtnText: context.l10n.no,
                    confirmBtnColor: Colors.green,
                    onConfirmBtnTap: () {
                      onDeletePressed();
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
