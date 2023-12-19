import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:dio/dio.dart";

class GovernorateRepository {
  final Dio _dio;

  GovernorateRepository._(this._dio);

  static GovernorateRepository get _instance =>
      GovernorateRepository._(NetworkClient.dio);
  static GovernorateRepository get instance => _instance;

  Future<List<GovernorateDetailsModel>> getAll() async {
    final response = await _dio.get("cities");
    return (response.data["data"] as List)
        .map((item) => GovernorateDetailsModel.fromJson(item))
        .toList();
  }
}
