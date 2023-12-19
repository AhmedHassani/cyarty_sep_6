import "dart:io";

import "package:cyarty/models/id.dart";
import "package:dio/dio.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "profile_update_request.freezed.dart";
part "profile_update_request.g.dart";

@freezed
class ProfileUpdateRequest with _$ProfileUpdateRequest {
  @jsonSerializable
  const factory ProfileUpdateRequest({
    required String name,
    required String serviceName,
    required ID serviceGovernorateId,
    required ID serviceCityId,
    required ID serviceTypeId,
    required String serviceAddress,
    required String serviceDescription,
    required String servicePhone,
    @JsonKey(name: "serviceImages[]") required List<File> serviceImages,
  }) = _ProfileUpdateRequest;

  factory ProfileUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$ProfileUpdateRequestFromJson(json);
}
