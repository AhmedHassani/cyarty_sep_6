import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/id.dart";
import "package:cyarty/model/request/profile_update_request.dart";
import "package:dio/dio.dart";

class ProfileRepository {
  final Dio _dio;

  ProfileRepository._(this._dio);

  static ProfileRepository get _instance =>
      ProfileRepository._(NetworkClient.dio);
  static ProfileRepository get instance => _instance;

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
