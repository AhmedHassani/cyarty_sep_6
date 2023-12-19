import "dart:io";

import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/id.dart';
import 'package:cyarty/api/models/responses/message_model.dart';
import 'package:cyarty/api/models/responses/room_model.dart';
import "package:dio/dio.dart";

class ChatRepository2 {
  final Dio _dio;

  ChatRepository2._(this._dio);

  static ChatRepository2 get _instance => ChatRepository2._(ApiClient.dio);
  static ChatRepository2 get instance => _instance;

  Future<Map<String, dynamic>> sendTextMessage({
    required ID userId,
    required String content,
  }) async {
    final Map<String, dynamic> data = {
      "to_user_id": userId,
      "content_type": "text",
      "message": content,
    };

    final response = await _dio.post(
      "chat/messages",
      data: data,
    );

    return response.data["data"];
  }

  Future<List<MessageModel>> getChatMessages({
    required ID userId,
  }) async {
    final response = await _dio.get("chat/user/$userId/messages");

    return response.data["data"]
        .map<MessageModel>((e) => MessageModel.fromJson(e))
        .toList();
  }

  Future<List<RoomModel>> getAllRooms() async {
    final response = await _dio.get("chat/rooms");
    return (response.data["data"] as List)
        .map((e) => RoomModel.fromJson(e))
        .toList();
  }

  Future<Map<String, dynamic>> deleteRoom({
    required ID id,
  }) async {
    final response = await _dio.delete("chat/rooms/$id");
    return response.data["data"];
  }

  Future<Map<String, dynamic>> sendImageMessage({
    required ID userId,
    required File image,
  }) async {
    final data = FormData.fromMap(
      {
        "to_user_id": userId,
        "content_type": "image",
        "image": await MultipartFile.fromFile(
          image.path,
          filename: image.path.split("/").last,
        ),
      },
    );

    final response = await _dio.post("chat/messages", data: data);

    return response.data["data"];
  }

  Future<Map<String, dynamic>> delete({
    required ID id,
  }) async {
    final response = await _dio.delete("chat/rooms/$id");
    return response.data["data"];
  }

  Future<dynamic> getAllChatRooms() async {
    final response = await _dio.get("chat/rooms");

    return response.data["data"];
  }

  Future<dynamic> sendFileMessage(
    ID userId,
    File image,
  ) async {
    var formData = FormData.fromMap(
      {
        "to_user_id": userId,
        "content_type": "image",
        "image": MultipartFile.fromFileSync(
          image.path,
          filename: image.path.split("/").last,
        ),
      },
    );

    final response = await _dio.post("chat/messages", data: formData);

    return response.data["data"];
  }
}
