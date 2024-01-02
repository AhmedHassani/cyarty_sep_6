import 'package:cyarty/common_lib.dart';
import "package:dio/dio.dart";
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'news_repository.g.dart';

@riverpod
NewsRepository newsRepository(NewsRepositoryRef ref) {
  return NewsRepository._(ref);
}

class NewsRepository {
  final NewsRepositoryRef _ref;

  const NewsRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<PaginationModel<NewsModel>> getAll({
    required int page,
    required int perPage,
  }) async {
    final queryParameters = {
      "page": page,
      "per_page": perPage,
    };

    final response = await _dio.get(
      "news",
      queryParameters: queryParameters,
    );

    return PaginationModel.fromJson(
      response.data["data"],
      (value) => NewsModel.fromJson(value as Map<String, dynamic>),
    );
  }
}
