import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/responses/services_model.dart';
import "package:dio/dio.dart";

class ServicesRepository {
  final Dio _dio;

  ServicesRepository._(this._dio);

  static ServicesRepository get _instance =>
      ServicesRepository._(ApiClient.dio);
  static ServicesRepository get instance => _instance;

  Future<List<ServiceDetailsModel>> getAll() async {
    final response = await _dio.get("services");

    return (response.data["data"] as List)
        .map((e) => ServiceDetailsModel.fromJson(e))
        .toList();
  }
}
