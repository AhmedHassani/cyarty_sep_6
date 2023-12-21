import 'package:cross_file/cross_file.dart';
import 'package:cyarty/api/api.dart';
import 'package:cyarty/pagination/pagination_model.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_repository.g.dart';

@riverpod
ChatRepository chatRepository(ChatRepositoryRef ref) {
  return ChatRepository._(ref);
}

class ChatRepository {
  final Ref _ref;

  const ChatRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<Map<String, dynamic>> sendTextMessage(MessageTextRequest body) async {
    final Map<String, dynamic> data = body.toJson();

    final response = await _dio.post(
      "chat/messages",
      data: data,
    );

    return response.data["data"];
  }

  Future<PaginationModel<MessageModel>> getChatMessages({
    required ID recipientId,
    required int page,
    required int perPage,
  }) async {
    final response = await _dio.get(
      "chat/user/$recipientId/messages",
      queryParameters: {
        "page": page,
        "per_page": perPage,
      },
    );

    final value = response.data["data"];
    return PaginationModel<MessageModel>(
      total: value["total"] as int,
      data: (value["data"] as List)
          .map((item) => MessageModel.fromJson(item))
          .toList(),
    );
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

  Future<Map<String, dynamic>> sendImageMessage(
    MessageImageRequest body,
  ) async {
    final FormData data = FormData.fromMap(body.toJson());

    final response = await _dio.post("chat/messages", data: data);

    return response.data["data"];
  }

  Future<dynamic> getAllChatRooms() async {
    final response = await _dio.get("chat/rooms");

    return response.data["data"];
  }

  Future<dynamic> sendFileMessage({
    required ID userId,
    required XFile image,
  }) async {
    final data = FormData.fromMap(
      {
        "to_user_id": userId,
        "content_type": "image",
        "image": MultipartFile.fromFileSync(
          image.path,
          filename: image.path.split("/").last,
        ),
      },
    );

    final response = await _dio.post("chat/messages", data: data);

    return response.data["data"];
  }
}
