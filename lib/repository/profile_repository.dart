import 'dart:convert';

import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/model/request/profile_request.dart';
import 'package:cyarty/model/response/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ProfileRepository {
  Future<Either<Failure, Response>> fetchFields() async {
    try {
      final response = await Network.dio.get('service-types');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(
          message: e.response!.data['user_message'],
          errors: {'error': e.response!.data['message']},
          statusCode: e.response!.statusCode.toString()));
    }
  }

  Future<Either<Failure, Response>> deleteServiceImage(int id) async {
    try {
      final response = await Network.dio.delete('services/images/$id');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(
          message: e.response!.data['user_message'],
          errors: {'error': e.response!.data['message']},
          statusCode: e.response!.statusCode.toString()));
    }
  }

  Future<Either<Failure, Response>> fetchUser(int id) async {
    try {
      final response = await Network.dio.get('users/$id');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> fetchGovernorates() async {
    try {
      final response = await Network.dio.get('cities');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(
          message: e.response!.data['user_message'],
          errors: {'error': e.response!.data['message']},
          statusCode: e.response!.statusCode.toString()));
    }
  }

  Future<Either<Failure, Response>> updateProfile(
      ProfileRequest profileRequest, String id) async {
    List uploadList = [];
    for (var file in profileRequest.service_images) {
      var multipartFile = await MultipartFile.fromFile(file.path);
      uploadList.add(multipartFile);
    }
    print(uploadList);
    print(id);
    var formData = FormData.fromMap({
      'name': profileRequest.name,
      'service_name': profileRequest.service_name,
      'service_governorate_id': profileRequest.service_governorate_id,
      'service_city_id': profileRequest.service_city_id,
      'service_address': profileRequest.service_address,
      'service_description': profileRequest.service_description,
      'service_type_id': profileRequest.service_type_id,
      'service_phone': profileRequest.service_phone,
      'service_images[]': profileRequest.service_images
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split('/').last,
            ),
          )
          .toList()
    });
    print(formData.fields);
    try {
      final response = await Network.dio.post(
        'users/$id',
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      return Right(response);
    } on DioError catch (e) {
      throw Exception(e.message);
    }
  }
}

final profileRepository = ProfileRepository();
