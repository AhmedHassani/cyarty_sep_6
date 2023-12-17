import "package:cyarty/config/user_type.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "login_request.freezed.dart";
part "login_request.g.dart";

@freezed
class LoginRequest with _$LoginRequest {
  @jsonSerializable
  const factory LoginRequest({
    required String phone,
    required String password,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
class LoginResponse with _$LoginResponse {
  @jsonSerializable
  const factory LoginResponse({
    required ID id,
    required String token,
    required String name,
    required UserType type,
    required String phone,
    required String? email,
    required String? storagePrefix,
    required List<dynamic> images,
    required dynamic serviceType,
    required dynamic service,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}
