import 'package:cyarty/api/api.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'services_repository.g.dart';

@riverpod
ServicesRepository servicesRepository(ServicesRepositoryRef ref) {
  return ServicesRepository._(ref);
}

class ServicesRepository {
  final Ref _ref;

  const ServicesRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<List<ServiceDetailsModel>> getAll() async {
    final response = await _dio.get("services");

    return (response.data["data"] as List)
        .map((e) => ServiceDetailsModel.fromJson(e))
        .toList();
  }
}
