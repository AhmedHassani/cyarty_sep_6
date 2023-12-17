import "dart:convert";

import "package:cyarty/config/functions.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/request/register_request.dart";
import "package:cyarty/model/request/verify_request.dart";
import "package:cyarty/model/response/failure.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";

class RegisterRepository2 {
  final Dio _dio;

  RegisterRepository2._(this._dio);

  static RegisterRepository2 get _instance =>
      RegisterRepository2._(NetworkClient.dio);
  static RegisterRepository2 get instance => _instance;

  Future<RegisterResponse> register(RegisterRequest body) async {
    final Map<String, dynamic> data = body.toJson();

    final response = await _dio.post(
      "auth/register",
      data: data,
    );

    return RegisterResponse.fromJson(response.data["data"]);
  }

  Future<Either<Failure, Response>> verify(VerifyRequest verifyRequest) async {
    try {
      var formData = jsonEncode({
        "otp": verifyRequest.otp,
        "phone": verifyRequest.phone,
      });
      print(formData);
      var response =
          await NetworkClient.dio.post("auth/verify", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"erroe": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> resendOtp(String phone) async {
    try {
      var formData = jsonEncode({
        "phone": phone,
      });
      print(formData);
      var response =
          await NetworkClient.dio.post("auth/resend", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"erroe": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }
}

class RegisterRepository {
  Future<Either<Failure, Response>> register(
    RegisterRequest registerRequest,
  ) async {
    try {
      var formData = jsonEncode({
        "name": registerRequest.name,
        "email": "",
        "password": registerRequest.password,
        "c_password": registerRequest.cPassword,
        "phone": registerRequest.phone,
        "user_type": registerRequest.userType,
        "device_id": deviceIdentifier,
      });

      var response =
          await NetworkClient.dio.post("auth/register", data: formData);

      return Right(response);
    } on DioException catch (e) {
      print(e.error);
      print(e.response!.data);
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: e.response!.data["message"],
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> verify(VerifyRequest verifyRequest) async {
    try {
      var formData = jsonEncode({
        "otp": verifyRequest.otp,
        "phone": verifyRequest.phone,
      });
      print(formData);
      var response =
          await NetworkClient.dio.post("auth/verify", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"erroe": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> resendOtp(String phone) async {
    try {
      var formData = jsonEncode({
        "phone": phone,
      });
      print(formData);
      var response =
          await NetworkClient.dio.post("auth/resend", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"erroe": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }
}

final registerRepository = RegisterRepository();
