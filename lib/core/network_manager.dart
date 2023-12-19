import "package:awesome_dio_interceptor/awesome_dio_interceptor.dart";
import "package:cyarty/config/constant.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";

import "api_response.dart";

R castDioException<R>({
  required Object? error,
  required StackTrace? stackTrace,
  required R Function(ApiErrorResponse response) apiError,
  required R Function() orElse,
}) {
  if (error is DioException) {
    final response = error.response;
    if (response == null) {
      return orElse();
    } else if (response.data != null) {
      return apiError(ApiErrorResponse.fromJson(response.data));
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
      "Accept-Language": settingBox.get("lang", defaultValue: "en"),
    });

    return handler.next(options);
  }
}

class ApiClient {
  static const int offset = 0;
  static const int limit = 15;

  static const String baseURL = "https://cyarty.com";

  static String getFullImageURL(String path) {
    return "$baseURL/storage/$path";
  }

  static Dio get dio {
    const Duration duration = Duration(seconds: 10);

    final dio = Dio(
      BaseOptions(
        baseUrl: "$baseURL/api/v1/",
        sendTimeout: duration,
        receiveTimeout: duration,
        connectTimeout: duration,
        headers: {
          // "Accept": "*/*",
          // "Content-Type": "application/json",
          // "CY-API-Key": "zO7bIz1PJeqqq74W6XPSDzuADQZtLU3X",
          "Cache-Control": "no-cache",
          "Content-Type": "application/json",
          "Accept-Language": "en",
          "Accept": "application/json",
          "CY-API-KEY": "zO7bIz1PJeqqq74W6XPSDzuADQZtLU3X",
          "Device-UID": "UID001",
          //
          "Authorization":
              "Bearer 1|MECs21jNwZXV6Nt0seg2z9wx1cum3ft8RPPpTH9uaa5dae57",
        },
      ),
    );

    dio.interceptors.add(Authenticator());
    dio.interceptors.add(
      AwesomeDioInterceptor(
        logRequestTimeout: true,
        logRequestHeaders: true,
        logResponseHeaders: true,
        logger: debugPrint,
      ),
    );

    return dio;
  }
}
