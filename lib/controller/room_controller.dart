import 'package:cyarty/config/functions.dart';
import 'package:cyarty/model/response/room.dart';
import 'package:cyarty/repository/chat_repository.dart';
import 'package:get/get.dart';

class RoomController extends GetxController {
  RxList<Room> rooms = <Room>[].obs;
  RxList<Room> filteredRooms = <Room>[].obs;
  RxBool isLoading = true.obs;
  @override
  void onInit() {
    fetchRooms();
    super.onInit();
  }

  deleteRoom(int id, int index) async {
    final result = await chatRepository.deleteChatRooms(id);

    result.fold((l) {}, (r) {
      rooms.removeAt(index);
      Get.back();
      showSuccess(context: context, message: 'تم حذف الدردشة بنجاح');
    });
  }

  fetchRooms() async {
    final result = await chatRepository.fetchChatRooms();

    result.fold((l) {
      print(l);
      isLoading.value = false;
    }, (r) {
      isLoading.value = false;
      var resulData = r.data['data'];
      for (var element in resulData) {
        rooms.add(Room.fromMap(element));
        filteredRooms.add(Room.fromMap(element));
      }
    });
  }

  filterRoom(String query) async {
    print('query $query');
    if (query.isEmpty) {
      rooms.value = filteredRooms;
    } else {
      rooms.value = rooms
          .where(
              (p0) => p0.userName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }
}
