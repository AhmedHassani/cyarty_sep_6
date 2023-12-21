import 'package:cyarty/api/models/id.dart';
import 'package:cyarty/api/json_serializable.dart';
import 'package:cyarty/api/models/user_type.dart';
import "package:freezed_annotation/freezed_annotation.dart";

part "login_request.freezed.dart";
part "login_request.g.dart";

@freezed
class LoginRequest with _$LoginRequest {
  @jsonSerializable
  const factory LoginRequest({
    required String phone,
    required String password,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}

@freezed
class LoginResponse with _$LoginResponse {
  @jsonSerializable
  const factory LoginResponse({
    required ID id,
    required String token,
    required String name,
    required UserType type,
    required String phone,
    required String? email,
    required String? storagePrefix,
    required List<String> images,
    required String? serviceId,
    required LoginResponseServiceType? serviceType,
    required LoginResponseService? service,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
class LoginResponseServiceType with _$LoginResponseServiceType {
  const LoginResponseServiceType._();
  @jsonSerializable
  const factory LoginResponseServiceType({
    required ID id,
    @JsonKey(name: "name") required String nameEn,
    required String nameAr,
    required String description,
    required String imagePath,
  }) = _LoginResponseServiceType;

  String name(String locale) {
    return switch (locale) {
      "ar" => nameAr,
      _ => nameEn,
    };
  }

  factory LoginResponseServiceType.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseServiceTypeFromJson(json);
}

@freezed
class LoginResponseService with _$LoginResponseService {
  @jsonSerializable
  const factory LoginResponseService({
    required ID id,
    required String name,
    required String? address,
    required String phone,
    required ID governorateId,
    required ID cityId,
    required ID userId,
    required ID serviceTypeId,
    required String? description,
    required List<String> images,
  }) = _LoginResponseService;

  factory LoginResponseService.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseServiceFromJson(json);
}
