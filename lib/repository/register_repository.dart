import 'dart:convert';

import 'package:cyarty/config/functions.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/model/request/register_request.dart';
import 'package:cyarty/model/request/verify_request.dart';
import 'package:cyarty/model/response/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class RegisterRepository {
  Future<Either<Failure, Response>> register(
      RegisterRequest registerRequest) async {
    try {
      var formData = jsonEncode({
        "name": registerRequest.name,
        "email": "",
        "password": registerRequest.password,
        "c_password": registerRequest.c_password,
        "phone": registerRequest.phone,
        "user_type": registerRequest.user_type,
      });

      var response = await Network.dio.post('auth/register',
          options: Options(headers: {
            'device-id': idOfDevice,
          }),
          data: formData);
      //print('uuid register ================= ${uuid.v1()}');
      return Right(response);
    } on DioError catch (e) {
      print(e.error);
      print(e.response!.data);
      return Left(Failure(
          message: e.response!.data['user_message'],
          errors: e.response!.data['message'],
          statusCode: e.response!.statusCode.toString()));
    }
  }

  Future<Either<Failure, Response>> verify(VerifyRequest verifyRequest) async {
    try {
      var formData = jsonEncode({
        "otp": verifyRequest.otp,
        "phone": verifyRequest.phone,
      });
      print(formData);
      var response = await Network.dio.post('auth/verify', data: formData);
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(
          message: e.response!.data['user_message'],
          errors: {'erroe': e.response!.data['message']},
          statusCode: e.response!.statusCode.toString()));
    }
  }

  Future<Either<Failure, Response>> resendOtp(String phone) async {
    try {
      var formData = jsonEncode({
        "phone": phone,
      });
      print(formData);
      var response = await Network.dio.post('auth/resend', data: formData);
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(
          message: e.response!.data['user_message'],
          errors: {'erroe': e.response!.data['message']},
          statusCode: e.response!.statusCode.toString()));
    }
  }
}

final registerRepository = RegisterRepository();
