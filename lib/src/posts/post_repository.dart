import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/responses/car_add_request.dart';
import 'package:cyarty/api/models/responses/post_model.dart';
import 'package:cyarty/pagination/pagination_model.dart';
import "package:dio/dio.dart";

abstract final class PostsFilters {
  static const String serviceTypeId = "service_type_id";
  static const String content = "content";
}

class PostsRepository {
  final Dio _dio;

  PostsRepository(this._dio);

  static PostsRepository get _instance => PostsRepository(ApiClient.dio);
  static PostsRepository get instance => _instance;

  Future<PaginationModel<PostModel>> getAll({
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

    final value = response.data["data"];

    return PaginationModel<PostModel>(
      total: value["total"] as int,
      data: (value["data"] as List)
          .map((item) => PostModel.fromJson(item))
          .toList(),
    );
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
