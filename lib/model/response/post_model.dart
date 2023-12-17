import "package:cyarty/config/user_type.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "../id.dart";

part "post_model.freezed.dart";
part "post_model.g.dart";

enum PostStatus {
  published,
}

enum PostPerType {
  otp,
}

enum PostModelToLoad {
  postCarForSale,
  postCarForRent,
  postSparePart,
}

@freezed
class PostModel with _$PostModel {
  @jsonSerializable
  const factory PostModel({
    required ID id,
    required String content,
    required ID userId,
    required PostStatus status,
    required String? price,
    required PostPerType per,
    required ID serviceTypeId,
    required ID serviceId,
    required PostModelToLoad modelToLoad,
    required DateTime createdAt,
    required String? phoneNumber,
    required String? address,
    required String postedAgo,
    required PostUserModel? user,
    required PostServiceModel? service,
    required PostServiceTypeModel serviceType,
    required List<PostImageModel> images,
    required PostCarForSaleModel? postCarForSale,
    required PostCarForRent? postSparePart,
    required PostSparePart? postModel,
  }) = _PostModel;

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);
}

@freezed
class PostUserModel with _$PostUserModel {
  @jsonSerializable
  const factory PostUserModel({
    required ID id,
    required String name,
    required UserType userType,
    required String phone,
  }) = _PostUserModel;

  factory PostUserModel.fromJson(Map<String, dynamic> json) =>
      _$PostUserModelFromJson(json);
}

@freezed
class PostServiceModel with _$PostServiceModel {
  @jsonSerializable
  const factory PostServiceModel({
    required ID id,
    required String name,
    required String? address,
  }) = _PostServiceModel;

  factory PostServiceModel.fromJson(Map<String, dynamic> json) =>
      _$PostServiceModelFromJson(json);
}

@freezed
class PostServiceTypeModel with _$PostServiceTypeModel {
  @jsonSerializable
  const factory PostServiceTypeModel({
    required ID id,
    required String name,
  }) = _PostServiceTypeModel;

  factory PostServiceTypeModel.fromJson(Map<String, dynamic> json) =>
      _$PostServiceTypeModelFromJson(json);
}

@freezed
class PostImageModel with _$PostImageModel {
  @jsonSerializable
  const factory PostImageModel({
    required ID id,
    required String imagePath,
    required ID postId,
  }) = _PostImageModel;

  factory PostImageModel.fromJson(Map<String, dynamic> json) =>
      _$PostImageModelFromJson(json);
}

@freezed
class PostBrandModel with _$PostBrandModel {
  @jsonSerializable
  const factory PostBrandModel({
    required ID id,
    required String name,
  }) = _PostBrandModel;

  factory PostBrandModel.fromJson(Map<String, dynamic> json) =>
      _$PostBrandModelFromJson(json);
}

@freezed
class PostModelModel with _$PostModelModel {
  @jsonSerializable
  const factory PostModelModel({
    required ID id,
    required String name,
    required ID brandId,
  }) = _PostModelModel;

  factory PostModelModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelModelFromJson(json);
}

@freezed
class PostCarForSaleModel with _$PostCarForSaleModel {
  @jsonSerializable
  const factory PostCarForSaleModel({
    required ID id,
    required ID postId,
    required ID brandId,
    required ID modelId,
    required String year,
    required String color,
    required String distanceValue,
    required String unit,
    required PostBrandModel brand,
    required PostModelModel model,
  }) = _PostCarForSaleModel;

  factory PostCarForSaleModel.fromJson(Map<String, dynamic> json) =>
      _$PostCarForSaleModelFromJson(json);
}

@freezed
class PostCarForRent with _$PostCarForRent {
  @jsonSerializable
  const factory PostCarForRent() = _PostCarForRent;

  factory PostCarForRent.fromJson(Map<String, dynamic> json) =>
      _$PostCarForRentFromJson(json);
}

@freezed
class PostSparePart with _$PostSparePart {
  @jsonSerializable
  const factory PostSparePart({
    required ID id,
    required ID postId,
    required ID brandId,
    required ID modelId,
    required String fromYear,
    required String toYear,
    required PostBrandModel brand,
    required PostModelModel model,
  }) = _PostSparePart;

  factory PostSparePart.fromJson(Map<String, dynamic> json) =>
      _$PostSparePartFromJson(json);
}
