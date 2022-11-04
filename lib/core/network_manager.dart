import 'package:cyarty/config/constant.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Network {
  static final dio = Dio(
    BaseOptions(
      baseUrl: 'http://cyarty.com/api/v1/',
      receiveDataWhenStatusError: true,
    ),
  );

  static Future<void> initializeInterceptors() async {
    dio.interceptors.add(RetryInterceptor(
      dio: dio,
      logPrint: print,
      retryDelays: const [
        // set delays between retries (optional)
        Duration(seconds: 1), // wait 1 sec before first retry
        Duration(seconds: 2), // wait 2 sec before second retry
        Duration(seconds: 3), // wait 3 sec before third retry
      ],
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (request, handler) async {
        Box tokenBox = Get.find<Box>(tag: TOKEN);

        // var token = await GetStorage().read('login_token');
        var token = tokenBox.get(TOKEN) ?? '';

        if (token != '') {
          request.headers['Authorization'] = 'Bearer $token';
        }
        var headers = {
          'Accept': 'application/json',
          'Accept-Language': 'en',
        };

        request.headers.addAll(headers);

        return handler.next(request); //continue
      },
      onResponse: (response, handler) {
        return handler.next(response); // continue
      },
      onError: (error, handler) {
        return handler.next(error); //continue
      },
    ));
  } // end of initializeInterceptor

}
