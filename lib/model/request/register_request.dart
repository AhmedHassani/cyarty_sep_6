import "package:cyarty/config/user_type.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "register_request.freezed.dart";
part "register_request.g.dart";

@freezed
class RegisterRequest with _$RegisterRequest {
  @jsonSerializable
  factory RegisterRequest({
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
