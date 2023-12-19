import "package:cyarty/common_lib.dart";
import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/requests/register_request.dart';
import 'package:cyarty/api/models/requests/verify_request.dart';
import "package:dio/dio.dart";

class RegisterRepository2 {
  final Dio _dio;

  RegisterRepository2._(this._dio);

  static RegisterRepository2 get _instance =>
      RegisterRepository2._(ApiClient.dio);
  static RegisterRepository2 get instance => _instance;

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
