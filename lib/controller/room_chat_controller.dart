import "dart:io";

import "package:cyarty/config/snack_bar.dart";
import "package:cyarty/model/response/message_model.dart";
import "package:cyarty/model/response/room_model.dart";
import "package:cyarty/repository/chat_repository.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:get/get.dart";
import "package:image_picker/image_picker.dart";

class RoomChatController extends GetxController {
  final RoomModel room;

  RoomChatController(this.room);

  RxList<MessageModel> messages = <MessageModel>[].obs;

  Rx<File> image = File("").obs;
  RxBool loading = true.obs;
  ScrollController scrollController = ScrollController();
  @override
  void onInit() {
    fetchMessages().then((value) {
      print("aa");

      if (scrollController.hasClients) {
      } else {
        print(scrollController.hasClients);
      }
    });
    super.onInit();
  }

  Future<bool> sendMessage(String text) async {
    final result = await chatRepository.sendTextMessage(room.userId, text);

    result.fold((l) {
      print(l);
    }, (r) {
      print(r);

      fetchMessages().then((value) {
        if (scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        }
      });
    });
    return result.isRight();
  }

  Future<void> fetchMessages() async {
    final result = await chatRepository.fetchChatMessages(room.userId);

    result.fold((l) {
      loading.value = false;
      print(l);
    }, (r) {
      loading.value = false;
      messages.clear();
      final resultData = r.data["data"];
      for (var element in resultData) {
        final map = MessageModel.fromJson(element);
        if (!messages.contains(map)) messages.add(map);
      }
      messages.value = messages.reversed.toList();
    });
  }

  Future<bool> sendFileMessage() async {
    final result =
        await chatRepository.sendFileMessage(room.userId, image.value);

    result.fold((l) {
      print(l);
    }, (r) {
      print(r);
      fetchMessages().then((value) {
        if (scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        }
      });
    });
    return result.isRight();
  }

  Future uploadImage(BuildContext context) async {
    try {
      final imageSource =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      image.value = File(imageSource!.path);
      showSuccess(
        context: context,
        message: "تم اضافه الصورة ب امكانك ارسالها الان",
      );
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
    }
  }

  Future uploadImage2(BuildContext context) async {
    try {
      final imageSource =
          await ImagePicker().pickImage(source: ImageSource.camera);
      image.value = File(imageSource!.path);
      showSuccess(
        context: context,
        message: "تم اضافه الصورة ب امكانك ارسالها الان",
      );
    } on PlatformException catch (e) {
      print("Failed to pick image: $e");
    }
  }
}
