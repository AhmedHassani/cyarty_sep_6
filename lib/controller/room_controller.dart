import "package:cyarty/config/functions.dart";
import "package:cyarty/model/response/room.dart";
import "package:cyarty/repository/chat_repository.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

class RoomController extends GetxController {
  final rooms = <Room>[].obs;
  final filteredRooms = <Room>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    fetchRooms();
    super.onInit();
  }

  Future<void> deleteRoom(
    BuildContext context,
    int id,
    int index,
  ) async {
    final result = await chatRepository.deleteChatRooms(id);

    result.fold((l) {}, (r) {
      rooms.removeAt(index);
      Get.back();
      showSuccess(context: context, message: "تم حذف الدردشة بنجاح");
    });
  }

  Future<void> fetchRooms() async {
    final result = await chatRepository.fetchChatRooms();

    result.fold((l) {
      print(l);
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      var resulData = r.data["data"];
      for (var element in resulData) {
        rooms.add(Room.fromMap(element));
        filteredRooms.add(Room.fromMap(element));
      }
    });
  }

  Future<void> filterRoom(String query) async {
    print("query $query");
    if (query.isEmpty) {
      rooms.value = filteredRooms;
    } else {
      rooms.value = rooms
          .where(
            (value) =>
                value.userName.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
  }
}
