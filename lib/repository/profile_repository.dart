import "package:cyarty/core/network_manager.dart";
import "package:cyarty/model/request/profile_request.dart";
import "package:cyarty/model/response/failure.dart";
import "package:cyarty/model/response/governorate_details_model.dart";
import "package:cyarty/model/response/service_type_model.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";

class GovernorateRepository {
  final Dio _dio;

  GovernorateRepository._(this._dio);

  static GovernorateRepository get _instance =>
      GovernorateRepository._(NetworkClient.dio);
  static GovernorateRepository get instance => _instance;

  Future<List<GovernorateDetailsModel>> getAll() async {
    final response = await _dio.get("cities");
    return (response.data["data"] as List)
        .map((item) => GovernorateDetailsModel.fromJson(item))
        .toList();
  }
}

class ServiceTypeRepository {
  final Dio _dio;

  ServiceTypeRepository._(this._dio);

  static ServiceTypeRepository get _instance =>
      ServiceTypeRepository._(NetworkClient.dio);
  static ServiceTypeRepository get instance => _instance;

  Future<List<ServiceTypeModel>> getAll() async {
    final response = await _dio.get("service-types");
    return (response.data["data"] as List)
        .map((item) => ServiceTypeModel.fromJson(item))
        .toList();
  }
}

// class UserRepository2 {
//   final Dio _dio;

//   UserRepository2._(this._dio);

//   static UserRepository2 get _instance => UserRepository2._(NetworkClient.dio);
//   static UserRepository2 get instance => _instance;
// }

class ProfileRepository {
  Future<Either<Failure, Response>> deleteServiceImage(int id) async {
    try {
      final response = await NetworkClient.dio.delete("services/images/$id");
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.response!.data["user_message"],
          errors: {"error": e.response!.data["message"]},
          statusCode: e.response!.statusCode.toString(),
        ),
      );
    }
  }

  Future<Either<Failure, Response>> fetchUser(int id) async {
    try {
      final response = await NetworkClient.dio.get("users/$id");
      return Right(response);
    } on DioException {
      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }

  Future<Either<Failure, Response>> updateProfile(
    ProfileRequest profileRequest,
    String id,
  ) async {
    List uploadList = [];
    for (var file in profileRequest.serviceImages) {
      var multipartFile = await MultipartFile.fromFile(file.path);
      uploadList.add(multipartFile);
    }
    print(uploadList);
    print(id);
    var formData = FormData.fromMap({
      "name": profileRequest.name,
      "service_name": profileRequest.serviceName,
      "service_governorate_id": profileRequest.serviceGovernorateID,
      "service_city_id": profileRequest.serviceCityID,
      "service_address": profileRequest.serviceAddress,
      "service_description": profileRequest.serviceDescription,
      "service_type_id": profileRequest.serviceTypeID,
      "service_phone": profileRequest.servicePhone,
      "service_images[]": profileRequest.serviceImages
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split("/").last,
            ),
          )
          .toList(),
    });
    print(formData.fields);
    try {
      final response = await NetworkClient.dio.post(
        "users/$id",
        data: formData,
        options: Options(
          contentType: "multipart/form-data",
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );
      return Right(response);
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}

final profileRepository = ProfileRepository();
