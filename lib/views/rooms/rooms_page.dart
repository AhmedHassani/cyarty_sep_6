import "package:cyarty/common_lib.dart";
import "package:cyarty/controller/room_controller.dart";
import "package:cyarty/model/response/room.dart";
import "package:cyarty/views/posts/posts_page.dart";
import "package:cyarty/views/room_chat/room_chat.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:get/get.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:quickalert/quickalert.dart";

class RoomsPage extends HookConsumerWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = Get.put(RoomController());
    final size = MediaQuery.sizeOf(context);

    final controller = useTextEditingController();
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      drawer: const AppDrawer(active: DrawerDestinations.home),
      appBar: const DefaultAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ColumnPadded(
          children: [
            PostSearchField(
              controller: controller,
              onClearPressed: () {},
              onSearchPressed: () {},
            ),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  final room = c.rooms[index];

                  return RoomListTile(
                    room: room,
                    onDeletePressed: () {
                      c.deleteRoom(context, room.roomID, index);
                    },
                  );
                },
                separatorBuilder: (context, index) {
                  return const SizedBox.square(dimension: 12);
                },
                itemCount: c.rooms.length,
              ),
            ),
          ],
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

  final Room room;
  final VoidCallback onDeletePressed;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(8);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      elevation: 0,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: () {
          Get.to(() => RoomChatPage(room: room));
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
