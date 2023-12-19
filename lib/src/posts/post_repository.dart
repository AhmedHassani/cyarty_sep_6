import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/responses/car_add_request.dart';
import 'package:cyarty/api/models/responses/post_model.dart';
import "package:dio/dio.dart";

class PostsRepository2 {
  final Dio _dio;

  PostsRepository2(this._dio);

  static PostsRepository2 get _instance => PostsRepository2(ApiClient.dio);
  static PostsRepository2 get instance => _instance;

  Future<List<PostModel>> getAll({
    required int offset,
    required int limit,
    required String? filterBy,
    required String? filterValue,
  }) async {
    final queries = {
      "offset": offset,
      "limit": limit,
      if (filterBy != null) "filter_by": filterBy,
      if (filterValue != null) "filter_value": filterValue,
    };

    final response = await _dio.get(
      "posts",
      queryParameters: queries,
    );

    return (response.data["data"] as List)
        .map((item) => PostModel.fromJson(item))
        .toList();
  }

  Future<List<PostModel>> getCurrentUserPosts({
    required int offset,
    required int limit,
    required String? filterBy,
    required String? filterValue,
  }) async {
    final queries = {
      "offset": offset,
      "limit": limit,
      if (filterBy != null) "filter_by": filterBy,
      if (filterValue != null) "filter_value": filterValue,
    };

    final response = await _dio.get(
      "users/posts/myPosts",
      queryParameters: queries,
    );

    return (response.data["data"] as List)
        .map((item) => PostModel.fromJson(item))
        .toList();
  }

  Future<Map<String, dynamic>> addCarPost(CarPostAddRequest body) async {
    final map = body.toJson();

    final data = FormData.fromMap(
      {
        ...map
          ..update(
            postAddUnionKey,
            (value) => int.parse(map[postAddUnionKey]),
          ),
      },
    );
    final response = await _dio.post("posts", data: data);
    return response.data["data"];
  }
}
