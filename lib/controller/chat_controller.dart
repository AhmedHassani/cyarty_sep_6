import "dart:io";

import "package:cyarty/model/response/message_model.dart";
import "package:cyarty/repository/chat_repository.dart";
import "package:get/get.dart";

class ChatController extends GetxController {
  ChatController({
    required this.recipientId,
  });

  final int recipientId;

  final messages = <MessageModel>[].obs;

  final image = File("").obs;
  final loading = true.obs;

  @override
  void onInit() {
    fetchMessages();
    super.onInit();
  }

  Future<bool> sendMessage(String text) async {
    final result = await chatRepository.sendTextMessage(recipientId, text);

    result.fold(
      (l) {},
      (r) {
        fetchMessages();
      },
    );
    return result.isRight();
  }

  Future<void> fetchMessages() async {
    final result = await chatRepository.fetchChatMessages(recipientId);

    result.fold((l) {
      loading.value = false;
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
    final result = await chatRepository.sendFileMessage(
      recipientId,
      image.value,
    );

    result.fold(
      (l) {},
      (r) {
        fetchMessages();
      },
    );
    return result.isRight();
  }
}
