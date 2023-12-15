import "package:awesome_dio_interceptor/awesome_dio_interceptor.dart";
import "package:cyarty/config/constant.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:hive_flutter/hive_flutter.dart";

class Network {
  static Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://cyarty.com/api/v1/",
        receiveDataWhenStatusError: true,
        sendTimeout: const Duration(minutes: 1),
        receiveTimeout: const Duration(minutes: 1),
        connectTimeout: const Duration(minutes: 1),
      ),
    );

    dio.interceptors.add(alice.getDioInterceptor());
    dio.interceptors.add(
      AwesomeDioInterceptor(
        logRequestTimeout: false,
        logRequestHeaders: false,
        logResponseHeaders: false,
        logger: debugPrint,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) async {
          Box tokenBox = Get.find<Box>(tag: tokenTag);
          Box settingBox = Get.find<Box>(tag: settingsTag);

          var token = tokenBox.get(tokenTag) ?? "";

          if (token != "") {
            request.headers["Authorization"] = "Bearer $token";
          }
          var headers = {
            "Accept": "application/json",
            "Accept-Language": settingBox.get("lang", defaultValue: "en"),
            "CY-API-Key": "zO7bIz1PJeqqq74W6XPSDzuADQZtLU3X",
          };

          request.headers.addAll(headers);

          return handler.next(request); //continue
        },
        onResponse: (response, handler) {
          print(response.requestOptions);
          print(response.headers);
          return handler.next(response);
        },
        onError: (error, handler) {
          return handler.next(error); //continue
        },
      ),
    );

    return dio;
  }
}
