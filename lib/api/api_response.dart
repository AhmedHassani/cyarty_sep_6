import 'package:cyarty/api/json_serializable.dart';
import "package:freezed_annotation/freezed_annotation.dart";

part "api_response.freezed.dart";
part "api_response.g.dart";

class ApiErrorResponseConverter
    implements JsonConverter<Map<String, List<String>>, Object?> {
  const ApiErrorResponseConverter();

  @override
  Map<String, List<String>> fromJson(Object? json) {
    if (json is Map<String, dynamic>) {
      return json.map(
        (key, value) => MapEntry(
          key,
          (value as List<dynamic>).map((e) => e.toString()).toList(),
        ),
      );
    } else if (json is List) {
      if (json.isEmpty) {
        return {};
      }

      final list = json.map((e) => e as Map<String, dynamic>).toList();

      return {
        "error": [
          list.first["error"],
        ],
      };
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
class ApiErrorResponse with _$ApiErrorResponse {
  @jsonSerializable
  const factory ApiErrorResponse({
    required bool success,
    required String userMessage,
    @JsonKey(name: "message")
    @ApiErrorResponseConverter()
    required Map<String, List<String>> messages,
  }) = _ApiErrorResponse;

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorResponseFromJson(json);
}

@Freezed(genericArgumentFactories: true)
class ApiDataResponse<T> with _$ApiDataResponse<T> {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: true,
    createFactory: true,
    checked: true,
    explicitToJson: true,
    genericArgumentFactories: true,
  )
  const factory ApiDataResponse({
    required bool success,
    required T? data,
    required String message,
  }) = _ApiDataResponse<T>;

  factory ApiDataResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) =>
      _$ApiDataResponseFromJson<T>(json, fromJsonT);
}
