import "package:cyarty/common_lib.dart";
import "package:dio/dio.dart";

class RegisterRepository {
  final Dio _dio;

  RegisterRepository._(this._dio);

  static RegisterRepository get _instance =>
      RegisterRepository._(ApiClient.dio);
  static RegisterRepository get instance => _instance;

  Future<RegisterResponse> register(RegisterRequest body) async {
    final Map<String, dynamic> data = body.toJson();

    final response = await _dio.post("auth/register", data: data);

    return RegisterResponse.fromJson(response.data["data"]);
  }

  Future<dynamic> verify(VerifyRequest body) async {
    final data = body.toJson();

    var response = await _dio.post("auth/verify", data: data);
    return response.data["data"];
  }

  Future<dynamic> resendOtp({required String phone}) async {
    final data = {"phone": phone};

    var response = await _dio.post("auth/resend", data: data);
    return response.data["data"];
  }
}
