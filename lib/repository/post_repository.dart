import 'dart:convert';
import 'dart:io';

import 'package:cyarty/config/constant.dart';
import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/database/user.dart';
import 'package:cyarty/model/response/failure.dart';
import 'package:cyarty/model/response/logged_user.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' as Get;
import 'package:hive/hive.dart';

class PostRepository {
  Box users = Get.Get.find<Box>(tag: USER);
  Future<Either<Failure, Response>> fetchPosts(int offset, int limit) async {
    try {
      print(offset);
      final response =
          await Network.dio.get('posts?offset=$offset&limit=$limit');
      return Right(response);
    } on DioError catch (e) {
      print(e.response);
      print(e.message);

      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> fetchSearchPosts(
      String word, int offset, int limit) async {
    try {
      print(offset);
      final response = await Network.dio
          .get('posts?offset=$offset&limit=$limit&keyword=$word');
      return Right(response);
    } on DioError catch (e) {
      print(e.response);
      print(e.message);

      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> postCarForSale(
      String content,
      int price,
      int brand_id,
      int model_id,
      int year,
      String color,
      int distance,
      List<File> files) async {
    final UserResult loggedUser = users.get('user');

    print('important ${loggedUser.service_id}');
    var formData = FormData.fromMap({
      "type": "supply",
      "content": content,
      "per": "otp",
      "service_type_id": 1,
      "unit": "km",
      "price": price,
      "brand_id": brand_id,
      "model_id": model_id,
      "year": year == 0 ? null : year,
      "color": color.isEmpty ? null : color,
      "distance_value": distance == 0 ? null : distance,
      "images[]": files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split('/').last,
            ),
          )
          .toList(),
    });
    try {
      final response = await Network.dio.post('posts', data: formData);
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(
          message: e.message, errors: {'error': e.message}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> postCarForRent(
      String content,
      int price,
      int brand_id,
      int model_id,
      int year,
      String color,
      String per,
      List<File> files) async {
    final UserResult loggedUser = users.get('user');

    var formData = FormData.fromMap({
      'type': "supply",
      'content': content,
      "per": per,
      "year": year,
      "color": color,
      "service_type_id": 2,
      'price': price,
      'brand_id': brand_id,
      'model_id': model_id,
      'images[]': files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split('/').last,
            ),
          )
          .toList()
    });
    try {
      final response = await Network.dio.post('posts', data: formData);
      return Right(response);
    } on DioError catch (e) {
      return Left(
          Failure(message: e.message, errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> postSparePart(
      String content,
      int price,
      String status,
      int brand_id,
      int model_id,
      int yearForm,
      int yearTo,
      List<File> files) async {
    final UserResult loggedUser = users.get('user');

    var formData = FormData.fromMap({
      'type': "supply",
      'content': content,
      "per": "otp",
      "service_type_id": 4,
      'price': price,
      'brand_id': brand_id,
      'model_id': model_id,
      'from_year': yearForm == 0 ? null : yearForm,
      'to_year': yearTo == 0 ? null : yearTo,
      'status': status,
      'images[]': files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split('/').last,
            ),
          )
          .toList()
    });
    try {
      final response = await Network.dio.post('posts', data: formData);
      return Right(response);
    } on DioError catch (e) {
      return Left(
          Failure(message: e.message, errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> postWorkshops(
      String content, int price, List<File> files) async {
    final UserResult loggedUser = users.get('user');

    var formData = FormData.fromMap({
      'type': "supply",
      'content': content,
      "per": "otp",
      "service_type_id": 5,
      'price': price,
      'images[]': files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split('/').last,
            ),
          )
          .toList()
    });
    try {
      final response = await Network.dio.post('posts', data: formData);
      return Right(response);
    } on DioError catch (e) {
      return Left(
          Failure(message: e.message, errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> postRoadAssistant(
      String content, int price, List<File> files) async {
    final UserResult loggedUser = users.get('user');

    var formData = FormData.fromMap({
      'type': "supply",
      'content': content,
      "per": "otp",
      "service_type_id": 3,
      "price": price,
      "images[]": files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split('/').last,
            ),
          )
          .toList()
    });
    try {
      final response = await Network.dio.post('posts', data: formData);
      return Right(response);
    } on DioError catch (e) {
      return Left(
          Failure(message: e.message, errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> fetchMyPosts(int offset, int limit) async {
    try {
      final response =
          await Network.dio.get('users/posts/myPosts?offset:0&limit=10');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> deleteMyPosts(
      int user_id, int post_id) async {
    try {
      final response =
          await Network.dio.delete('users/$user_id/posts/$post_id');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }

  Future<Either<Failure, Response>> postComment(
      String content, int post_id) async {
    try {
      final data = jsonEncode({'content': content});
      final response =
          await Network.dio.post('posts/$post_id/comments', data: data);
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }
}

final postRepository = PostRepository();
