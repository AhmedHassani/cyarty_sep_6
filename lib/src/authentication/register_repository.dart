import "package:cyarty/common_lib.dart";
import "package:dio/dio.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part 'register_repository.g.dart';

@riverpod
RegisterRepository registerRepository(RegisterRepositoryRef ref) {
  return RegisterRepository._(ref);
}

class RegisterRepository {
  final Ref _ref;

  const RegisterRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<RegisterResponse> register(RegisterRequest body) async {
    final Map<String, dynamic> data = body.toJson();

    final response = await _dio.post("auth/register", data: data);

    return RegisterResponse.fromJson(response.data["data"]);
  }

  Future<LoginResponse> verify(VerifyRequest body) async {
    final data = body.toJson();

    var response = await _dio.post("auth/verify", data: data);
    return LoginResponse.fromJson(response.data["data"]);
  }

  Future<ResendOtpResponse> resendOtp({required String phone}) async {
    final data = {"phone": phone};

    var response = await _dio.post("auth/resend", data: data);

    return ResendOtpResponse.fromJson(response.data["data"]);
  }
}
