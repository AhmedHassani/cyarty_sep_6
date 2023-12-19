import "package:cyarty/config/constant.dart";
import "package:cyarty/config/user_type.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:faker/faker.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "../id.dart";

part "profile_model.freezed.dart";
part "profile_model.g.dart";

var fakeProfile = const ProfileModel(
  id: 1,
  token: "token",
  name: "name",
  type: UserType.customer,
  phone: "phone",
  email: "email",
  images: [],
  serviceType: null,
  service: null,
);

@freezed
class ProfileModel with _$ProfileModel {
  @jsonSerializable
  const factory ProfileModel({
    required ID id,
    required String? token,
    required String name,
    required UserType type,
    required String phone,
    required String? email,
    required List<String> images,
    required ProfileServiceTypeModel? serviceType,
    required ProfileServiceModel? service,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);
}

@freezed
class ProfileServiceTypeModel with _$ProfileServiceTypeModel {
  @jsonSerializable
  const factory ProfileServiceTypeModel({
    required ID id,
    required String? name,
    required String? description,
    required String? imagePath,
    required ProfilePivotModel? pivot,
  }) = _ProfileServiceTypeModel;

  factory ProfileServiceTypeModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileServiceTypeModelFromJson(json);
}

@freezed
class ProfilePivotModel with _$ProfilePivotModel {
  @jsonSerializable
  const factory ProfilePivotModel({
    required int? userId,
    required int? serviceId,
  }) = _ProfilePivotModel;

  factory ProfilePivotModel.fromJson(Map<String, dynamic> json) =>
      _$ProfilePivotModelFromJson(json);
}

@freezed
class ProfileServiceModel with _$ProfileServiceModel {
  @jsonSerializable
  const factory ProfileServiceModel({
    required ID id,
    required String? name,
    required String? address,
    required String? phone,
    required int? governorateId,
    required int? cityId,
    required int? userId,
    required int? serviceTypeId,
    required String? description,
    required String? createdAt,
    required String? updatedAt,
    required List<ProfileServiceImagesModel>? images,
  }) = _ProfileServiceModel;

  factory ProfileServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileServiceModelFromJson(json);
}

@freezed
class ProfileServiceImagesModel with _$ProfileServiceImagesModel {
  const ProfileServiceImagesModel._();

  @jsonSerializable
  const factory ProfileServiceImagesModel({
    required ID id,
    required ID serviceId,
    required String imagePath,
  }) = _ProfileServiceImagesModel;

  String get imageURL {
    return faker.image.image();
    // return getFullImageURL(imagePath);
  }

  factory ProfileServiceImagesModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileServiceImagesModelFromJson(json);
}
