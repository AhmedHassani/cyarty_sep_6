import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/responses/service_type_model.dart';
import "package:dio/dio.dart";

class ServiceTypeRepository {
  final Dio _dio;

  ServiceTypeRepository._(this._dio);

  static ServiceTypeRepository get _instance =>
      ServiceTypeRepository._(ApiClient.dio);
  static ServiceTypeRepository get instance => _instance;

  Future<List<ServiceTypeModel>> getAll() async {
    final response = await _dio.get("service-types");
    return (response.data["data"] as List)
        .map((item) => ServiceTypeModel.fromJson(item))
        .toList();
  }
}
