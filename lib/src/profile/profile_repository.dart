import 'package:cyarty/common_lib.dart';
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

  Future<Map<String, dynamic>> updateProfile(ProfileUpdateRequest body) async {
    final FormData data = FormData.fromMap(body.toJson());

    final id = _ref.read(authenticationProvider)?.id;
    if (id == null) throw Exception("User is not authenticated");

    final response = await _dio.put(
      "users/$id",
      data: data,
    );
    return response.data["data"];
  }

  Future<Map<String, dynamic>> updateCompleteVenderProfile({
    required ID id,
    required String token,
    required ProfileUpdateRequest body,
  }) async {
    final FormData data = FormData.fromMap(body.toJson());

    final response = await _dio.put(
      "users/$id",
      data: data,
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          // "Content-Type": "multipart/form-data",
          // "Accept": "multipart/form-data",
        },
      ),
    );
    return response.data["data"];
  }
}
