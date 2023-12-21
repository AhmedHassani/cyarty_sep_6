import 'package:cyarty/api/api.dart';
import 'package:cyarty/pagination/pagination_model.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'post_repository.g.dart';

@riverpod
PostsRepository postsRepository(PostsRepositoryRef ref) {
  return PostsRepository._(ref);
}

abstract final class PostsFilters {
  static const String serviceTypeId = "service_type_id";
  static const String content = "content";
}

class PostsRepository {
  final Ref _ref;

  const PostsRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<PaginationModel<PostModel>> getAll({
    required int page,
    required int perPage,
    required String? filterBy,
    required String? filterValue,
    required String? keyword,
  }) async {
    final queries = {
      "page": page,
      "per_page": perPage,
      if (filterBy != null) "filter_by": filterBy,
      if (filterValue != null) "filter_value": filterValue,
      if (keyword != null) "keyword": keyword,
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

  Future<PaginationModel<PostModel>> getCurrentUserPosts({
    required int page,
    required int perPage,
    required String? filterBy,
    required String? filterValue,
  }) async {
    final queryParameters = {
      "page": page,
      "per_page": perPage,
      if (filterBy != null) "filter_by": filterBy,
      if (filterValue != null) "filter_value": filterValue,
    };

    final response = await _dio.get(
      "users/posts/myPosts",
      queryParameters: queryParameters,
    );

    final value = response.data["data"];

    return PaginationModel<PostModel>(
      total: value["total"] as int,
      data: (value["data"] as List)
          .map((item) => PostModel.fromJson(item))
          .toList(),
    );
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
