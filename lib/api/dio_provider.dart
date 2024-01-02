import "package:awesome_dio_interceptor/awesome_dio_interceptor.dart";
import "package:cyarty/alice.dart";
import "package:cyarty/common_lib.dart";
import "package:cyarty/src/settings/settings_provider.dart";
import "package:dio/dio.dart";
import "package:hooks_riverpod/hooks_riverpod.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";

part 'dio_provider.g.dart';

const String _cyApiKey = "zO7bIz1PJeqqq74W6XPSDzuADQZtLU3X";

@riverpod
Dio dio(DioRef ref) {
  const Duration duration = Duration(minutes: 2);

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

  dio.interceptors.addAll([
    ref.read(aliceProvider).getDioInterceptor(),
    _GenericInterceptor(ref),
    AwesomeDioInterceptor(
      logRequestTimeout: true,
      logRequestHeaders: true,
      logResponseHeaders: true,
      logger: debugPrint,
    ),
  ]);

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

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    final statusCode = response.statusCode;
    final data = response.data;
    print("response.data $data");
    if ((statusCode == 401 || statusCode == 403) &&
        data != null &&
        data["message"] == "Unauthenticated.") {
      await _ref.read(authenticationProvider.notifier).clear();
      _ref.read(appRouterProvider).replace(const LoginRoute());
    }

    return handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final data = err.response?.data;

    final isBlocked = statusCode == 403;

    final invalidToken = statusCode == 401 &&
        data != null &&
        data["message"] == "Unauthenticated.";

    final authenticationData = _ref.read(authenticationProvider);

    if ((isBlocked || invalidToken) && authenticationData != null) {
      await _ref.read(authenticationProvider.notifier).clear();
      _ref.read(appRouterProvider).replace(const LoginRoute());
    }
    handler.next(err);
  }
}
