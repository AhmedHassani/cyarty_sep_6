import "dart:convert";
import "dart:io";

import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/failure.dart";
import "package:cyarty/model/response/message_model.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";

class ChatRepository2 {
  final Dio _dio;

  ChatRepository2._(this._dio);

  static ChatRepository2 get _instance => ChatRepository2._(NetworkClient.dio);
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

  Future<List<MessageModel>> getAll({
    required ID userId,
  }) async {
    final response = await _dio.get("chat/user/$userId/messages");

    return response.data["data"]
        .map<MessageModel>((e) => MessageModel.fromJson(e))
        .toList();
  }

  Future<Map<String, dynamic>> getAllRooms() async {
    final response = await _dio.get("chat/rooms");
    return response.data["data"];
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
}

class ChatRepository {
  Future<Either<Failure, Response>> sendTextMessage(
    ID userId,
    String content,
  ) async {
    final data = jsonEncode(
      {
        "to_user_id": userId,
        "content_type": "text",
        "message": content,
      },
    );

    try {
      final result = await NetworkClient.dio.post("chat/messages", data: data);

      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: e.response!.data["messages"],
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> fetchChatMessages(int userId) async {
    try {
      final result = await NetworkClient.dio.get("chat/user/$userId/messages");

      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: e.response!.data["messages"],
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> fetchChatRooms() async {
    try {
      final result = await NetworkClient.dio.get("chat/rooms");

      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: e.response!.data["messages"],
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> deleteChatRooms(int id) async {
    try {
      final result = await NetworkClient.dio.delete("chat/rooms/$id");

      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: e.response!.data["messages"],
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> sendFileMessage(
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

    try {
      final result =
          await NetworkClient.dio.post("chat/messages", data: formData);

      return Right(result);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: e.response!.data["messages"],
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }
}

final chatRepository = ChatRepository();
