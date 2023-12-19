import "package:cyarty/common_lib.dart";
import "package:cyarty/model/response/room_model.dart";
import "package:cyarty/repository/chat_repository.dart";
import "package:cyarty/views/chat/chat_page.dart";
import "package:cyarty/views/posts/post_list_tile.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:quickalert/quickalert.dart";

class RoomsPage extends HookConsumerWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = useAsyncState();

    final controller = useTextEditingController();

    final pagingController = usePagingController<RoomModel>(
      listen: (page) async => PaginationModel(
        data: await ChatRepository2.instance.getAllRooms(),
      ),
    );

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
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
                            ChatRepository2.instance.deleteRoom(
                              id: item.userId,
                            ),
                          );

                          state.value.whenOrNull(
                            data: (data) {},
                            error: (error, stackTrace) {
                              QuickAlert.show(
                                context: context,
                                type: QuickAlertType.error,
                                title: "",
                                text: error.toString(),
                              );
                            },
                            loading: () {},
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
          Get.to(
            () => ChatPage(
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
