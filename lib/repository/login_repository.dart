import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/requests/forgot_password.dart';
import 'package:cyarty/api/models/requests/login_request.dart';
import 'package:cyarty/api/models/requests/new_password_request.dart';
import "package:dio/dio.dart";

class LoginRepository2 {
  final Dio _dio;

  LoginRepository2._(this._dio);

  static LoginRepository2 get _instance => LoginRepository2._(ApiClient.dio);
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

  Future<dynamic> updateToken({
    required String token,
  }) async {
    final data = {"fcm_token": token};
    final response = await _dio.put("users/fcm/update", data: data);

    return response.data["data"];
  }

  Future<dynamic> resetPassword(
    ResetPasswordRequest body,
  ) async {
    final data = {
      "new_password": body.newPassword,
      "otp": body.otp,
      "phone": body.phone,
    };

    final response = await _dio.post("auth/newPassword", data: data);

    return response.data["data"];
  }
}
