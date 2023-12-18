import "dart:convert";
import "dart:io";

import "package:cyarty/config/constant.dart";
import "package:cyarty/core/network_manager.dart";
import "package:cyarty/database/user.dart";
import "package:cyarty/model/response/car_add_request.dart";
import "package:cyarty/model/response/failure.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:dartz/dartz.dart";
import "package:dio/dio.dart";
import "package:get/get.dart" as getx;
import "package:hive/hive.dart";

import "../config/functions.dart";

class PostsRepository2 {
  final Dio _dio;

  PostsRepository2(this._dio);

  static PostsRepository2 get _instance => PostsRepository2(NetworkClient.dio);
  static PostsRepository2 get instance => _instance;

  Future<List<PostModel>> getAll({
    required int offset,
    required int limit,
  }) async {
    final response = await _dio.get(
      "posts?offset=$offset&limit=$limit",
      options: Options(
        headers: {"Device-UID": deviceIdentifier},
      ),
    );

    return (response.data["data"] as List)
        .map((item) => PostModel.fromJson(item))
        .toList();
  }

  Future<Map<String, dynamic>> addCarForSale(CarAddRequest body) async {
    final data = FormData.fromMap(body.toJson());
    final response = await _dio.post("posts", data: data);
    return response.data["data"];
  }

  Future<Map<String, dynamic>> addCarSpareParts(
    CarSparePartsAddRequest body,
  ) async {
    final data = FormData.fromMap(body.toJson());
    final response = await _dio.post("posts", data: data);
    return response.data["data"];
  }
}

class PostRepository {
  Box users = getx.Get.find<Box>(tag: userTag);

  Future<Either<Failure, Response>> fetchPosts(int offset, int limit) async {
    try {
      print(offset);
      final response = await NetworkClient.dio.get(
        "posts?offset=$offset&limit=$limit",
        options: Options(
          headers: {
            "Device-UID": deviceIdentifier,
          },
        ),
      );
      print("ios haider===============${response.data}");
      return Right(response);
    } on DioException catch (e) {
      print(e.response);
      print(e.message);

      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }

  Future<Either<Failure, Response>> fetchSearchPosts(
    String word,
    int offset,
    int limit,
  ) async {
    try {
      print(offset);
      final response = await NetworkClient.dio.get(
        "posts?offset=$offset&limit=$limit&keyword=$word",
        options: Options(
          headers: {
            "Device-UID": deviceIdentifier,
          },
        ),
      );
      return Right(response);
    } on DioException catch (e) {
      print(e.response);
      print(e.message);

      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }

  Future<Either<Failure, Response>> postCarForSale(
    String content,
    int price,
    int brandId,
    int modelId,
    int year,
    String color,
    int distance,
    List<File> files,
  ) async {
    final UserResult loggedUser = users.get("user");

    print("important ${loggedUser.serviceID}");
    var formData = FormData.fromMap({
      "type": "supply",
      "content": content,
      "per": "otp",
      "service_type_id": 1,
      "unit": "km",
      "price": price,
      "brand_id": brandId,
      "model_id": modelId,
      "year": year == 0 ? null : year,
      "color": color.isEmpty ? null : color,
      "distance_value": distance == 0 ? null : distance,
      "images[]": files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split("/").last,
            ),
          )
          .toList(),
    });
    try {
      final response = await NetworkClient.dio.post("posts", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: {"error": e.message},
          statusCode: "",
        ),
      );
    }
  }

  Future<Either<Failure, Response>> postCarForRent(
    String content,
    int price,
    int brandId,
    int modelId,
    int year,
    String color,
    String per,
    List<File> files,
  ) async {
    var formData = FormData.fromMap({
      "type": "supply",
      "content": content,
      "per": per,
      "year": year,
      "color": color,
      "service_type_id": 2,
      "price": price,
      "brand_id": brandId,
      "model_id": modelId,
      "images[]": files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split("/").last,
            ),
          )
          .toList(),
    });
    try {
      final response = await NetworkClient.dio.post("posts", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: {"error": ""},
          statusCode: "",
        ),
      );
    }
  }

  Future<Either<Failure, Response>> postSparePart(
    String content,
    int price,
    String status,
    int brandId,
    int modelId,
    int yearForm,
    int yearTo,
    List<File> files,
  ) async {
    var formData = FormData.fromMap({
      "type": "supply",
      "content": content,
      "per": "otp",
      "service_type_id": 4,
      "price": price,
      "brand_id": brandId,
      "model_id": modelId,
      "from_year": yearForm == 0 ? null : yearForm,
      "to_year": yearTo == 0 ? null : yearTo,
      "status": status,
      "images[]": files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split("/").last,
            ),
          )
          .toList(),
    });
    try {
      final response = await NetworkClient.dio.post("posts", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: {"error": ""},
          statusCode: "",
        ),
      );
    }
  }

  Future<Either<Failure, Response>> postWorkshops(
    String content,
    List<File> files,
  ) async {
    var formData = FormData.fromMap({
      "type": "supply",
      "content": content,
      "per": "otp",
      "service_type_id": 5,
      "images[]": files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split("/").last,
            ),
          )
          .toList(),
    });
    try {
      final response = await NetworkClient.dio.post("posts", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: {"error": ""},
          statusCode: "",
        ),
      );
    }
  }

  Future<Either<Failure, Response>> postRoadAssistant(
    String content,
    int price,
    List<File> files,
  ) async {
    var formData = FormData.fromMap({
      "type": "supply",
      "content": content,
      "per": "otp",
      "service_type_id": 3,
      "price": price,
      "images[]": files
          .map(
            (item) => MultipartFile.fromFileSync(
              item.path,
              filename: item.path.split("/").last,
            ),
          )
          .toList(),
    });
    try {
      final response = await NetworkClient.dio.post("posts", data: formData);
      return Right(response);
    } on DioException catch (e) {
      return Left(
        Failure(
          message: e.message,
          errors: {"error": ""},
          statusCode: "",
        ),
      );
    }
  }

  Future<Either<Failure, Response>> fetchMyPosts(int offset, int limit) async {
    try {
      final response =
          await NetworkClient.dio.get("users/posts/myPosts?offset:0&limit=10");
      return Right(response);
    } on DioException {
      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }

  Future<Either<Failure, Response>> deleteMyPosts(
    int userId,
    int postId,
  ) async {
    try {
      final response =
          await NetworkClient.dio.delete("users/$userId/posts/$postId");
      return Right(response);
    } on DioException {
      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }

  Future<Either<Failure, Response>> postComment(
    String content,
    int postId,
  ) async {
    try {
      final data = jsonEncode({"content": content});
      final response =
          await NetworkClient.dio.post("posts/$postId/comments", data: data);
      return Right(response);
    } on DioException {
      return Left(Failure(message: "", errors: {"error": ""}, statusCode: ""));
    }
  }
}

final postRepository = PostRepository();
