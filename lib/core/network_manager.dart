import "package:awesome_dio_interceptor/awesome_dio_interceptor.dart";
import "package:cyarty/config/constant.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";

part "network_manager.freezed.dart";
part "network_manager.g.dart";

// "message": [
//   {
//     "error": "Verify your account"
//   }
// ],

// "success": false,
// "message": {
//   "phone": [
//     "The phone has already been taken."
//   ]
// },
// "user_message": "Please check your inputs"

class ApiExceptionMessageConverter
    implements JsonConverter<Map<String, List<String>>, Object?> {
  const ApiExceptionMessageConverter();

  @override
  Map<String, List<String>> fromJson(Object? json) {
    if (json is Map<String, dynamic>) {
      return json.map(
        (key, value) => MapEntry(
          key,
          (value as List<dynamic>).map((e) => e.toString()).toList(),
        ),
      );
    } else {
      return {};
    }
  }

  @override
  Object? toJson(Map<String, List<String>> object) {
    return object;
  }
}

@freezed
class ApiExceptionResponse with _$ApiExceptionResponse {
  @jsonSerializable
  factory ApiExceptionResponse({
    required bool success,
    required String userMessage,
    @ApiExceptionMessageConverter() required Map<String, List<String>> message,
  }) = _ApiExceptionResponse;

  factory ApiExceptionResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiExceptionResponseFromJson(json);
}

R castDioException<R>({
  required Object? error,
  required StackTrace? stackTrace,
  required R Function(ApiExceptionResponse response) apiError,
  required R Function() orElse,
}) {
  if (error is DioException) {
    final response = error.response;
    if (response == null) {
      return orElse();
    } else if (response.data != null) {
      return apiError(ApiExceptionResponse.fromJson(response.data));
    } else {
      return orElse();
    }
  } else {
    return orElse();
  }
}

class Authenticator extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final tokenBox = Get.find<Box>(tag: tokenTag);
    final settingBox = Get.find<Box>(tag: settingsTag);

    final token = tokenBox.get(tokenTag);

    if (token != null) {
      options.headers["Authorization"] = "Bearer $token";
    }

    options.headers.addAll({
      "Accept": "application/json",
      "Content-Type": "application/json",
      "Connection": "keep-alive",
      "Accept-Language": settingBox.get("lang", defaultValue: "en"),
      "CY-API-Key": "zO7bIz1PJeqqq74W6XPSDzuADQZtLU3X",
    });

    return handler.next(options);
  }
}

class Network {
  static Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://cyarty.com/api/v1/",
        // receiveDataWhenStatusError: true,
        contentType: "application/json",
        sendTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        connectTimeout: const Duration(seconds: 20),
      ),
    );

    // dio.interceptors.add(alice.getDioInterceptor());
    dio.interceptors.add(
      AwesomeDioInterceptor(
        logRequestTimeout: true,
        logRequestHeaders: true,
        logResponseHeaders: true,
        logger: debugPrint,
      ),
    );

    dio.interceptors.add(Authenticator());

    // dio.interceptors.add(
    //   InterceptorsWrapper(
    //     onRequest: (options, handler) {},
    //   ),
    // );

    return dio;
  }
}
