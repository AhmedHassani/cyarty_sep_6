import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "forgot_password.freezed.dart";
part "forgot_password.g.dart";

@freezed
class ForgotPasswordRequest with _$ForgotPasswordRequest {
  @jsonSerializable
  const factory ForgotPasswordRequest({
    required String phone,
  }) = _ForgotPasswordRequest;

  factory ForgotPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordRequestFromJson(json);
}

@freezed
class ForgotPasswordResponse with _$ForgotPasswordResponse {
  @jsonSerializable
  const factory ForgotPasswordResponse({
    required String otp,
  }) = _ForgotPasswordResponse;

  factory ForgotPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordResponseFromJson(json);
}
