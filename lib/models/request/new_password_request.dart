import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "new_password_request.freezed.dart";
part "new_password_request.g.dart";

@freezed
class ResetPasswordRequest with _$ResetPasswordRequest {
  @jsonSerializable
  const factory ResetPasswordRequest({
    required String newPassword,
    required String phone,
    required String otp,
  }) = _ResetPasswordRequest;

  factory ResetPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordRequestFromJson(json);
}
