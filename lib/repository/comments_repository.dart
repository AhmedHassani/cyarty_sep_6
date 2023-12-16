import "package:cyarty/core/api_response.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/request/comment_add.dart";
import "package:cyarty/model/response/comments.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:dio/dio.dart";

class CommentsRepository {
  final Dio _dio;

  const CommentsRepository._(this._dio);

  static CommentsRepository get _instance =>
      CommentsRepository._(NetworkClient.dio);
  static CommentsRepository get instance => _instance;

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
