import "package:cyarty/common_lib.dart";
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
      RegisterRepository2._(ApiClient.dio);
  static RegisterRepository2 get instance => _instance;

  Future<RegisterResponse> register(RegisterRequest body) async {
    final Map<String, dynamic> data = body.toJson();

    final response = await _dio.post("auth/register", data: data);

    return RegisterResponse.fromJson(response.data["data"]);
  }

  Future<Map<String, dynamic>> verify(VerifyRequest body) async {
    final data = body.toJson();

    var response = await ApiClient.dio.post("auth/verify", data: data);
    return response.data["data"];
  }
}

Future<Map<String, dynamic>> resendOtp({required String phone}) async {
  var data = {"phone": phone};

  var response = await ApiClient.dio.post("auth/resend", data: data);
  return response.data["data"];
}

class RegisterRepository {
  Future<Either<Failure, Response>> register(
    RegisterRequest registerRequest,
  ) async {
    try {
      var formData = {
        "name": registerRequest.name,
        "email": "",
        "password": registerRequest.password,
        "c_password": registerRequest.cPassword,
        "phone": registerRequest.phone,
        "user_type": registerRequest.userType,
        "device_id": "1234",
        // TODO: get device id
        // ref.read(getDeviceIdProvider),
      };

      var response = await ApiClient.dio.post("auth/register", data: formData);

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
      var formData = {
        "otp": verifyRequest.otp,
        "phone": verifyRequest.phone,
      };
      print(formData);
      var response = await ApiClient.dio.post("auth/verify", data: formData);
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

  Future<Either<Failure, Response>> resendOtp(String phone) async {
    try {
      var formData = {"phone": phone};
      print(formData);
      var response = await ApiClient.dio.post("auth/resend", data: formData);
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

final registerRepository = RegisterRepository();
