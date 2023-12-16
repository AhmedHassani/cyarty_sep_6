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

  RegisterRepository2(this._dio);

  static RegisterRepository2 get _instance => RegisterRepository2(Network.dio);
  static RegisterRepository2 get instance => _instance;
  Future<Map<String, dynamic>> register(RegisterRequest body) async {
    final Map<String, dynamic> data = {
      "name": body.name,
      "email": "",
      "password": body.password,
      "c_password": body.cPassword,
      "phone": body.phone,
      "user_type": body.userType,
      "device_id": identifier,
    };

    final response = await _dio.post(
      "auth/register",
      data: data,
    );

    return response.data;
  }

  Future<Either<Failure, Response>> verify(VerifyRequest verifyRequest) async {
    try {
      var formData = jsonEncode({
        "otp": verifyRequest.otp,
        "phone": verifyRequest.phone,
      });
      print(formData);
      var response = await Network.dio.post("auth/verify", data: formData);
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
      var response = await Network.dio.post("auth/resend", data: formData);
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
        "device_id": identifier,
      });

      var response = await Network.dio.post("auth/register", data: formData);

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
      var response = await Network.dio.post("auth/verify", data: formData);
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
      var response = await Network.dio.post("auth/resend", data: formData);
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
