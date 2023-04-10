import 'dart:io';

import 'package:cyarty/model/response/message.dart';
import 'package:cyarty/repository/chat_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ChatController extends GetxController {
  final receptientId;

  ChatController(
    {this.receptientId}
    );

  RxList<Message> messages = <Message>[].obs;

  Rx<File> image = File('').obs;
  RxBool loading = true.obs;
  ScrollController scrollController = ScrollController();
  @override
  void onInit() {
    fetchMessages().then((value) {
      print('aa');

      if (scrollController.hasClients) {
      } else {
        print(scrollController.hasClients);
      }
    });
    super.onInit();
  }

  Future<bool> sendMessage(String text) async {
    final result = await chatRepository.sendTextMessage(receptientId, text);

    result.fold((l) {
      print(l);
    }, (r) {
      print(r);
      fetchMessages().then((value) {
        print('aa');

        if (scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        } else {
          print(scrollController.hasClients);
        }
      });
    });
    return result.isRight();
  }

  Future<void> fetchMessages() async {
    final result = await chatRepository.fetchChatMessages(receptientId);

    result.fold((l) {
      loading.value = false;
      print(l);
    }, (r) {
      loading.value = false;
      messages.clear();
      final resultData = r.data['data'];
      for (var element in resultData) {
        if (!messages.contains(Message.fromMap(element))) {
          messages.add(Message.fromMap(element));
        }
      }
      messages.value = messages.reversed.toList();
    });
  }

  Future<bool> sendFileMessage() async {
    final result =
        await chatRepository.sendFileMessage(receptientId, image.value);

    result.fold((l) {
      print(l);
    }, (r) {
      print(r);
      fetchMessages().then((value) {
        print('aa');

        if (scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        } else {
          print(scrollController.hasClients);
        }
      });
    });
    return result.isRight();
  }

  Future uploadImage() async {
    try {
      XFile? imageSource =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      image.value = File(imageSource!.path);
      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }

  Future uploadImage2() async {
    try {
      XFile? imageSource =
          await ImagePicker().pickImage(source: ImageSource.camera);
      image.value = File(imageSource!.path);
      Get.back();
    } on PlatformException catch (e) {
      print('Failed to pick image: $e');
    }
  }
}
