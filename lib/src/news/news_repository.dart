import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/responses/news_model.dart';
import "package:dio/dio.dart";

class NewsRepository {
  final Dio _dio;

  NewsRepository._(this._dio);

  static NewsRepository get _instance => NewsRepository._(ApiClient.dio);
  static NewsRepository get instance => _instance;

  Future<List<NewsModel>> getAll({
    required int offset,
    required int limit,
  }) async {
    // return List.generate(limit, (index) {
    //   return NewsModel(
    //     id: index,
    //     roomId: index,
    //     toUserId: index,
    //     fromUserId: index,
    //     title: faker.lorem.sentence(),
    //     createdAt: faker.date.dateTime(),
    //     content: faker.lorem.sentences(5).join(" "),
    //     type: random.element(NewsType.values),
    //     postId: index,
    //     sender: NewsSenderModel(
    //       id: index,
    //       name: faker.person.name(),
    //     ),
    //   );
    // });

    final response = await _dio.get(
      "news?offset=$offset&limit=$limit",
    );

    return (response.data["data"] as List)
        .map((e) => NewsModel.fromJson(e))
        .toList();
  }
}
