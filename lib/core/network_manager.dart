import 'dart:convert';

import 'package:cyarty/config/constant.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Network {
  static final dio = Dio(
    BaseOptions(
      baseUrl: 'https://cyarty.com/api/v1/',
      receiveDataWhenStatusError: true,
    ),
  );

  static Future<void> initializeInterceptors() async {
    // dio.interceptors.add(alice.getDioInterceptor());
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (request, handler) async {
        Box tokenBox = Get.find<Box>(tag: TOKEN);
        Box settingBox = Get.find<Box>(tag: SETTINGS);

        // var token = await GetStorage().read('login_token');
        var token = tokenBox.get(TOKEN) ?? '';

        if (token != '') {
          request.headers['Authorization'] = 'Bearer $token';
        }
        var headers = {
          'Accept': 'application/json',
          'Accept-Language': settingBox.get('lang', defaultValue: 'en'),
        };

        request.headers.addAll(headers);

        return handler.next(request); //continue
      },
      onResponse: (response, handler) {
        print(response.requestOptions);
        print(response.headers);
        return handler.next(response); // continue
      },
      onError: (error, handler) {
        print(error.requestOptions.headers);
        print(error.requestOptions.baseUrl);
        print(error.requestOptions.path);
        print(error.response);
        print(jsonEncode(error.requestOptions.data));
        return handler.next(error); //continue
      },
    ));
  } // end of initializeInterceptor

}
