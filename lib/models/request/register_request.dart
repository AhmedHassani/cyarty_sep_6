import "package:cyarty/models/request/json_serializable.dart";
import "package:cyarty/models/user_type.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "register_request.freezed.dart";
part "register_request.g.dart";

@freezed
class RegisterRequest with _$RegisterRequest {
  @jsonSerializable
  const factory RegisterRequest({
    required String name,
    required String? email,
    required String password,
    required String cPassword,
    required String phone,
    required UserType userType,
    required String? deviceId,
  }) = _RegisterRequest;

  factory RegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestFromJson(json);
}

@freezed
class RegisterResponse with _$RegisterResponse {
  @jsonSerializable
  const factory RegisterResponse({
    required int id,
    required String phone,
    required String? email,
    required String otp,
  }) = _RegisterResponse;

  factory RegisterResponse.fromJson(Map<String, dynamic> json) =>
      _$RegisterResponseFromJson(json);
}
