import "package:cyarty/core/network_manager.dart";
import "package:dio/dio.dart";

class CommentsRepository {
  final Dio _dio;

  const CommentsRepository._(this._dio);

  static CommentsRepository get _instance => CommentsRepository._(Network.dio);
  static CommentsRepository get instance => _instance;

  Future<Map<String, dynamic>> getAll({
    required int chatID,
  }) async {
    final response = await _dio.get("posts/$chatID/comments");
    return response.data["data"];
  }

  Future<Map<String, dynamic>> add({
    required int postID,
    required String content,
  }) async {
    final Map<String, dynamic> data = {"content": content};
    final response = await _dio.post("posts/$postID/comments", data: data);
    return response.data["data"];
  }
}
