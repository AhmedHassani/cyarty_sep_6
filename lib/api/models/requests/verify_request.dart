import "package:freezed_annotation/freezed_annotation.dart";

import '../../json_serializable.dart';

part "verify_request.freezed.dart";
part "verify_request.g.dart";

@freezed
class VerifyRequest with _$VerifyRequest {
  @jsonSerializable
  const factory VerifyRequest({
    required String phone,
    required String otp,
  }) = _VerifyRequest;

  factory VerifyRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyRequestFromJson(json);
}
