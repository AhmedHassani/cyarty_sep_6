import 'package:cyarty/core/network_manager.dart';
import 'package:cyarty/model/response/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class CommentsRepository {
  Future<Either<Failure, Response>> fetchItems(int id) async {
    try {
      final response = await Network.dio.get('posts/$id/comments');
      return Right(response);
    } on DioError catch (e) {
      return Left(Failure(message: '', errors: {'error': ''}, statusCode: ''));
    }
  }
}

final commentsRepository = CommentsRepository();
