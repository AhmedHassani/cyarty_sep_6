import 'package:cyarty/api/api.dart';
import "package:dio/dio.dart";
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_repository.g.dart';

@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  return ProfileRepository._(ref);
}

class ProfileRepository {
  final Ref _ref;

  const ProfileRepository._(this._ref);

  Dio get _dio => _ref.read(dioProvider);

  Future<Map<String, dynamic>> deleteServiceImage({
    required ID id,
  }) async {
    final response = await _dio.delete("services/images/$id");
    return response.data["data"];
  }

  Future<Map<String, dynamic>> getUser({required ID id}) async {
    final response = await _dio.get("users/$id");
    return response.data["data"];
  }

  Future<Map<String, dynamic>> updateProfile({
    required ID id,
    required ProfileUpdateRequest body,
  }) async {
    final data = FormData.fromMap(body.toJson());

    final response = await _dio.post(
      "users/$id",
      data: data,
      options: Options(
        contentType: "multipart/form-data",
        followRedirects: false,
        validateStatus: (status) => status! < 500,
      ),
    );
    return response.data["data"];
  }
}
