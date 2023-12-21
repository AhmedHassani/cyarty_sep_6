import 'package:cyarty/api/api.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'brand_repository.g.dart';

@riverpod
BrandRepository brandRepository(BrandRepositoryRef ref) {
  return BrandRepository._(ref);
}

class BrandRepository {
  final Ref _ref;

  const BrandRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<List<BrandModel>> getAll() async {
    final response = await _dio.get("brands");

    return (response.data as List).map((e) => BrandModel.fromJson(e)).toList();
  }
}
