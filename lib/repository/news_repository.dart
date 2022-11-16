import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/model/response/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class NewsRepository {
  Future<Either<Failure, Response>> fetchNews(int offset, int limit) async {
    try {
      final response =
          await Network.dio.get('news?offset=$offset&limit=$limit');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }
}

final newsRepository = NewsRepository();
