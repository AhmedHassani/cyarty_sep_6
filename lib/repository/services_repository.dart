import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/failure.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";

class ServicesRepository {
  Future<Either<Failure, Response>> fetchServices() async {
    try {
      final response = await NetworkClient.dio.get("services");
      return Right(response);
    } on DioException {
      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }
}

final servicesRepository = ServicesRepository();
