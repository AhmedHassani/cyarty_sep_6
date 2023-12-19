import "package:cyarty/api/network_manager.dart";
import 'package:cyarty/api/models/responses/brand_model.dart';
import "package:dio/dio.dart";

class BrandRepository {
  final Dio _dio;

  BrandRepository._(this._dio);

  static BrandRepository get _instance => BrandRepository._(ApiClient.dio);
  static BrandRepository get instance => _instance;

  Future<List<BrandModel>> getAll() async {
    final response = await _dio.get("brands");

    return (response.data as List).map((e) => BrandModel.fromJson(e)).toList();
  }
}
