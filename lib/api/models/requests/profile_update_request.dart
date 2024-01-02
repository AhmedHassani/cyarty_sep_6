import "package:cross_file/cross_file.dart";
import 'package:cyarty/api/json_serializable.dart';
import 'package:cyarty/api/models/id.dart';
import "package:dio/dio.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "profile_update_request.freezed.dart";
part "profile_update_request.g.dart";

@Freezed(
  unionKey: "type",
)
class ProfileUpdateRequest with _$ProfileUpdateRequest {
  @jsonSerializable
  const factory ProfileUpdateRequest.vendor({
    required String name,
    required String serviceName,
    required ID serviceGovernorateId,
    required ID serviceCityId,
    required ID serviceTypeId,
    required String serviceAddress,
    required String serviceDescription,
    required String servicePhone,
    @JsonKey(name: "serviceImages[]") required List<XFile> serviceImages,
  }) = _ProfileUpdateRequestVendor;

  @jsonSerializable
  const factory ProfileUpdateRequest.customer({
    required String name,
  }) = _ProfileUpdateRequestCustomer;

  factory ProfileUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$ProfileUpdateRequestFromJson(json);
}
