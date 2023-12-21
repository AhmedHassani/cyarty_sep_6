import 'package:cyarty/api/api_response.dart';
import 'package:dio/dio.dart';

R castDioException<R>({
  required Object? error,
  required StackTrace? stackTrace,
  required R Function(ApiErrorResponse response) apiError,
  required R Function() orElse,
}) {
  if (error is DioException) {
    final response = error.response;

    final data = response?.data;
    if (data == null) {
      return orElse();
    } else if (data != null) {
      if (data["message"] != null) {
        final message = data["message"];
        return apiError(
          ApiErrorResponse(
            success: false,
            userMessage: message,
            messages: {
              "message": <String>[message],
            },
          ),
        );
      } else {
        return apiError(ApiErrorResponse.fromJson(data));
      }
    } else {
      return orElse();
    }
  } else {
    return orElse();
  }
}
