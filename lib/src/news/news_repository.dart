import 'package:cyarty/api/dio_provider.dart';
import 'package:cyarty/api/models/responses/news_model.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'news_repository.g.dart';

@riverpod
NewsRepository newsRepository(NewsRepositoryRef ref) {
  return NewsRepository._(ref);
}

class NewsRepository {
  final Ref _ref;

  const NewsRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<List<NewsModel>> getAll({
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

    return (response.data["data"] as List)
        .map((e) => NewsModel.fromJson(e))
        .toList();
  }
}
