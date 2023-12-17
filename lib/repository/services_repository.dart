import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/response/services_model.dart";
import "package:dio/dio.dart";

class ServicesRepository {
  final Dio _dio;

  ServicesRepository._(this._dio);

  static ServicesRepository get _instance =>
      ServicesRepository._(NetworkClient.dio);
  static ServicesRepository get instance => _instance;

  Future<List<ServiceDetailsModel>> getAll() async {
    final response = await _dio.get("services");

    return (response.data["data"] as List)
        .map((e) => ServiceDetailsModel.fromJson(e))
        .toList();
  }
}
