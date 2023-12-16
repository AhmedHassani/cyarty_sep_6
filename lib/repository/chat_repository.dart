import "dart:convert";
import "dart:io";

import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/failure.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";

class ChatRepository {
  Future<Either<Failure, Response>> sendTextMessage(
    int userId,
    String content,
  ) async {
    final data = jsonEncode(
      {"to_user_id": userId, "content_type": "text", "message": content},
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
    int userId,
    File image,
  ) async {
    var formData = FormData.fromMap({
      "to_user_id": userId,
      "content_type": "image",
      "image": MultipartFile.fromFileSync(
        image.path,
        filename: image.path.split("/").last,
      ),
    });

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
