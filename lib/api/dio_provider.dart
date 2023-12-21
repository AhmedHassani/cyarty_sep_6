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
        "Accept-Language": "en",
        "CY-API-KEY": _cyApiKey,
        "Device-UID": ref.read(getDeviceIdProvider),
        "Authorization":
            "Bearer 1|MECs21jNwZXV6Nt0seg2z9wx1cum3ft8RPPpTH9uaa5dae57",
      },
    ),
  );

  dio.interceptors.add(Authenticator(ref));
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

class Authenticator extends Interceptor {
  final Ref _ref;

  Authenticator(this._ref);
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

    return handler.next(options);
  }
}
