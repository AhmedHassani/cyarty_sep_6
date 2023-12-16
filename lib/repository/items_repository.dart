import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/failure.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";

class ItemsRepository {
  Future<Either<Failure, Response>> fetchItems(int id) async {
    try {
      final response = await NetworkClient.dio.get("services/$id/items");
      return Right(response);
    } on DioException {
      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }
}

final itemsRepository = ItemsRepository();
