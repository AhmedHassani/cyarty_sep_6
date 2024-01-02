import 'package:cyarty/common_lib.dart';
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

    return PaginationModel.fromJson(
      response.data["data"],
      (value) => PostModel.fromJson(value as Map<String, dynamic>),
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

    return PaginationModel.fromJson(
      response.data["data"],
      (value) => PostModel.fromJson(value as Map<String, dynamic>),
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

  Future<void> deletePost(ID postId) async {
    final userId = _ref.read(authenticationProvider)?.id;
    if (userId == null) throw Exception("User id is null");

    final response = await _dio.delete('users/$userId/posts/$postId');

    return response.data["data"];
  }
}
