import "package:awesome_dio_interceptor/awesome_dio_interceptor.dart";
import "package:cyarty/api/api.dart";
import "package:cyarty/authentication_provider.dart";
import "package:cyarty/device_id.dart";
import "package:cyarty/src/settings/settings_provider.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part 'dio_provider.g.dart';

const String _cyApiKey = "zO7bIz1PJeqqq74W6XPSDzuADQZtLU3X";

@riverpod
Dio dio(DioRef ref) {
  const Duration duration = Duration(seconds: 10);

  final dio = Dio(
    BaseOptions(
      baseUrl: "${ApiClient.baseURL}/api/v1/",
      sendTimeout: duration,
      receiveTimeout: duration,
      connectTimeout: duration,
      headers: {
        "Accept": "application/json",
        "Cache-Control": "no-cache",
        "Content-Type": "application/json",
        "CY-API-KEY": _cyApiKey,
      },
    ),
  );

  dio.interceptors.add(_GenericInterceptor(ref));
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

class _GenericInterceptor extends Interceptor {
  final Ref _ref;

  _GenericInterceptor(this._ref);
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final LoginResponse? authentication = _ref.read(authenticationProvider);

    final String? token = authentication?.token;
    if (token != null) {
      options.headers["Authorization"] = "Bearer $token";
    }

    final AppSettings settings = _ref.read(settingsPreferenceProvider);

    final String language = settings.locale.languageCode;
    options.headers.addAll({
      "Accept-Language": language,
    });

    final String? deviceId = _ref.read(getDeviceIdProvider);
    if (deviceId != null) {
      options.headers.addAll({
        "Device-UID": deviceId,
      });
    }

    return handler.next(options);
  }
}
