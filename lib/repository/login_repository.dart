import "dart:convert";

import "package:cyarty/core/api_response.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/request/forgot_password.dart";
import "package:cyarty/model/request/login_request.dart";
import "package:cyarty/model/request/new_password_request.dart";
import "package:cyarty/model/response/failure.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";

class LoginRepository2 {
  final Dio _dio;

  LoginRepository2._(this._dio);

  static LoginRepository2 get _instance =>
      LoginRepository2._(NetworkClient.dio);
  static LoginRepository2 get instance => _instance;

  Future<LoginResponse> login(LoginRequest body) async {
    final Map<String, dynamic> data = body.toJson();
    final response = await _dio.post(
      "auth/login",
      data: data,
    );
    return LoginResponse.fromJson(response.data);
  }

  Future<ForgotPasswordResponse> forgetPassword(
    ForgotPasswordRequest body,
  ) async {
    final Map<String, dynamic> data = body.toJson();
    final response = await _dio.post(
      "auth/forgetPassword",
      data: data,
    );
    return ForgotPasswordResponse.fromJson(response.data["data"]);
  }

  Future<Map<String, dynamic>> updateToken(String token) async {
    final Map<String, dynamic> data = {"fcm_token": token};
    final response = await _dio.put(
      "users/fcm/update",
      data: data,
    );

    return response.data;
  }

  Future<ApiDataResponse> resetPassword(
    ResetPasswordRequest body,
  ) async {
    final Map<String, dynamic> data = {
      "new_password": body.newPassword,
      "otp": body.otp,
      "phone": body.phone,
    };

    final response = await _dio.post(
      "auth/newPassword",
      data: data,
    );

    return ApiDataResponse.fromJson(response.data, (p0) => null);
  }
}

class LoginRepository {
  Future<Either<Failure, Response>> login(LoginRequest loginRequest) async {
    try {
      var formData = json.encode(
        {"phone": loginRequest.phone, "password": loginRequest.password},
      );
      final response =
          await NetworkClient.dio.post("auth/login", data: formData);

      return Right(response);
    } on DioException catch (e) {
      print(e.response);
      print(e.error);
      return Left(
        Failure(
          message: e.response!.data["user_message"].toString(),
          errors: {"error": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> forgetPassword(String phone) async {
    try {
      var formData = json.encode({"phone": phone});
      final response =
          await NetworkClient.dio.post("auth/forgetPassword", data: formData);

      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"error": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> updateToken(String token) async {
    try {
      var formData = json.encode({"fcm_token": token});
      final response =
          await NetworkClient.dio.put("users/fcm/update", data: formData);

      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"error": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> resetPassword(
    ResetPasswordRequest newPasswordRequest,
  ) async {
    try {
      var formData = json.encode({
        "new_password": newPasswordRequest.newPassword,
        "otp": newPasswordRequest.otp,
        "phone": newPasswordRequest.phone,
      });
      print(formData);
      final response =
          await NetworkClient.dio.post("auth/newPassword", data: formData);

      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"error": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }
}

final loginRepository = LoginRepository();
