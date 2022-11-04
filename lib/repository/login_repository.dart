import 'dart:convert';

import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/model/request/login_request.dart';
import 'package:cyarty/model/response/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class LoginRepository {
  Future<Either<Failure, Response>> login(LoginRequest loginRequest) async {
    try {
      var formData = json.encode(
          {"phone": loginRequest.phone, "password": loginRequest.password});
      final response = await Network.dio.post('auth/login', data: formData);

      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(
          message: e.response!.data['user_message'],
          errors: {'error': e.response!.data['message']},
          statusCode: e.response!.statusCode.toString()));
    }
  }
}

final loginRepository = LoginRepository();
