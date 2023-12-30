import 'package:cyarty/common_lib.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'resend_otp_response.freezed.dart';
part 'resend_otp_response.g.dart';

@freezed
class ResendOtpResponse with _$ResendOtpResponse {
  @jsonSerializable
  factory ResendOtpResponse() = _ResendOtpResponse;

  factory ResendOtpResponse.fromJson(Map<String, dynamic> json) =>
      _$ResendOtpResponseFromJson(json);
}
