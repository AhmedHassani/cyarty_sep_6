import 'package:cyarty/api/api.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service_type_repository.g.dart';

@riverpod
ServiceTypeRepository serviceTypeRepository(ServiceTypeRepositoryRef ref) {
  return ServiceTypeRepository._(ref);
}

class ServiceTypeRepository {
  final Ref _ref;

  const ServiceTypeRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<List<ServiceTypeModel>> getAll() async {
    final response = await _dio.get("service-types");
    return (response.data["data"] as List)
        .map((item) => ServiceTypeModel.fromJson(item))
        .toList();
  }
}
