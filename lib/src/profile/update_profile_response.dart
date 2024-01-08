import 'package:cyarty/common_lib.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_profile_response.freezed.dart';
part 'update_profile_response.g.dart';

@freezed
class UpdateProfileResponse with _$UpdateProfileResponse {
  @jsonSerializable
  const factory UpdateProfileResponse({
    required ID id,
    required String name,
    required String? email,
    required String phone,
    required UserType userType,
    required LoginResponseServiceType? serviceType,
    required LoginResponseService? service,
  }) = _UpdateProfileResponse;

  factory UpdateProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileResponseFromJson(json);
}
