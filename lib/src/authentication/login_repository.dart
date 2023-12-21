import 'package:cyarty/api/api.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_repository.g.dart';

@riverpod
LoginRepository loginRepository(LoginRepositoryRef ref) {
  return LoginRepository._(ref);
}

class LoginRepository {
  final Ref _ref;

  const LoginRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<LoginResponse> login(LoginRequest body) async {
    final Map<String, dynamic> data = body.toJson();
    final response = await _dio.post(
      "auth/login",
      data: data,
    );
    return LoginResponse.fromJson(response.data["data"]);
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
    required String firebaseToken,
    required String token,
  }) async {
    final data = {"fcm_token": firebaseToken};
    final response = await _dio.put(
      "users/fcm/update",
      data: data,
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
        },
      ),
    );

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
