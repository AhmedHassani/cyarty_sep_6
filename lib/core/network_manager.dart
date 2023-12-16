import "package:awesome_dio_interceptor/awesome_dio_interceptor.dart";
import "package:cyarty/config/constant.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";

R castDioException<R>({
  required Object? error,
  required StackTrace? stackTrace,
  required R Function(String userMessage, String message) apiError,
  required R Function() orElse,
}) {
  if (error is DioException) {
    final response = error.response;
    if (response == null) {
      return orElse();
    } else if (response.data) {
      return apiError(
        response.data["user_message"],
        response.data["message"],
      );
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
