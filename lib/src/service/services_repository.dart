import 'package:cyarty/api/api.dart';
import 'package:cyarty/pagination/pagination_model.dart';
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

  Future<PaginationModel<ServiceDetailsModel>> getAll({
    required int page,
    required int perPage,
    required String filterBy,
    required Object? filterValue,
  }) async {
    final response = await _dio.get(
      "services",
      queryParameters: {
        "page": page,
        "per_page": perPage,
        if (filterValue != null) ...{
          "filter_by": filterBy,
          "filter_value": filterValue,
        },
      },
    );

    return PaginationModel.fromJson(
      response.data["data"],
      (value) => ServiceDetailsModel.fromJson(value as Map<String, dynamic>),
    );
  }
}
