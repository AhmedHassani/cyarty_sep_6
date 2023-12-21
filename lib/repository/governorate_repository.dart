import 'package:cyarty/api/api.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'governorate_repository.g.dart';

@riverpod
GovernorateRepository governorateRepository(GovernorateRepositoryRef ref) {
  return GovernorateRepository._(ref);
}

class GovernorateRepository {
  final Ref _ref;

  const GovernorateRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<List<GovernorateDetailsModel>> getAll() async {
    final response = await _dio.get("cities");
    return (response.data["data"] as List)
        .map((item) => GovernorateDetailsModel.fromJson(item))
        .toList();
  }
}
