import 'package:cyarty/api/api.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'comments_repository.g.dart';

@riverpod
CommentsRepository commentsRepository(CommentsRepositoryRef ref) {
  return CommentsRepository._(ref);
}

class CommentsRepository {
  final Ref _ref;

  const CommentsRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<List<CommentModel>> getAll({
    required ID postID,
  }) async {
    final response = await _dio.get("posts/$postID/comments");
    return (response.data["data"] as List)
        .map((item) => CommentModel.fromJson(item))
        .toList();
  }

  Future<ApiDataResponse<CommentAddResponse>> add({
    required ID postID,
    required CommentAddRequest body,
  }) async {
    final Map<String, dynamic> data = body.toJson();
    final response = await _dio.post("posts/$postID/comments", data: data);

    return ApiDataResponse.fromJson(
      response.data,
      (p0) => CommentAddResponse.fromJson(p0 as Map<String, dynamic>),
    );
  }
}
