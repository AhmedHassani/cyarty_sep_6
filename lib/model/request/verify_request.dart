import "package:freezed_annotation/freezed_annotation.dart";

part "verify_request.freezed.dart";
part "verify_request.g.dart";

@freezed
class VerifyRequest with _$VerifyRequest {
  factory VerifyRequest({
    required String phone,
    required String otp,
  }) = _VerifyRequest;

  factory VerifyRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyRequestFromJson(json);
}
