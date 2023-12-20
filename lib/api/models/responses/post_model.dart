import 'package:cyarty/api/json_serializable.dart';
import 'package:cyarty/api/models/responses/car_add_request.dart';
import 'package:cyarty/api/models/user_type.dart';
import "package:freezed_annotation/freezed_annotation.dart";

import '../id.dart';

part "post_model.freezed.dart";
part "post_model.g.dart";

mixin PostModelMixin {
  ID get id;
  String? get phoneNumber;
  String? get address;
  String get postedAgo;
  String get content;
  List<PostImageModel> get images;
}

@Freezed(
  unionKey: "model_to_load",
  unionValueCase: FreezedUnionCase.pascal,
  fallbackUnion: "other",
)
class PostModel with _$PostModel {
  const PostModel._();
  @FreezedUnionValue("postCarForSale")
  @jsonSerializable
  const factory PostModel.forSale({
    required ID id,
    required String? phoneNumber,
    required String? address,
    required String postedAgo,
    required String content,
    required List<PostImageModel> images,
    required PostUserModel user,
    //
    required PostCarForSaleData postCarForSale,
    @JsonKey(fromJson: _priceFromJson) required double? price,
    required CarPerUnit per,
    required PostServiceModel? service,
    required PostServiceTypeModel serviceType,
  }) = PostCarForSaleModel;

  @FreezedUnionValue("postCarForRental")
  @jsonSerializable
  const factory PostModel.forRental({
    required ID id,
    required String? phoneNumber,
    required String? address,
    required String postedAgo,
    required String content,
    required List<PostImageModel> images,
    required PostUserModel user,
    //
    required PostCarForRentalData? postCarForRental,
    @JsonKey(fromJson: _priceFromJson) required double? price,
    required CarPerUnit per,
    required PostServiceModel? service,
    required PostServiceTypeModel serviceType,
  }) = PostCarForRentalModel;

  @FreezedUnionValue("postSparePart")
  @jsonSerializable
  const factory PostModel.sparePart({
    required ID id,
    required String? phoneNumber,
    required String? address,
    required String postedAgo,
    required String content,
    required List<PostImageModel> images,
    required PostUserModel user,
    //
    required PostSparePartsData postSparePart,
    @JsonKey(fromJson: _priceFromJson) required double? price,
    required CarPerUnit per,
    required PostServiceModel? service,
    required PostServiceTypeModel serviceType,
  }) = PostSparePartModel;

  @FreezedUnionValue("other")
  @jsonSerializable
  const factory PostModel.other({
    required ID id,
    required String? phoneNumber,
    required String? address,
    required String postedAgo,
    required String content,
    required List<PostImageModel> images,
    required PostUserModel user,
    //
    @JsonKey(fromJson: _priceFromJson) required double? price,
    required CarPerUnit per,
    required PostServiceModel? service,
    required PostServiceTypeModel serviceType,
  }) = PostOtherModel;

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);
}

double? _priceFromJson(dynamic value) {
  if (value == null) {
    return value;
  } else if (value is num) {
    return value.toDouble();
  } else if (value is String) {
    return double.tryParse(value);
  } else {
    return null;
  }
}

@freezed
class PostUserModel with _$PostUserModel {
  @jsonSerializable
  const factory PostUserModel({
    required ID id,
    required String name,
    required UserType userType,
    required String? phone,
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
class PostCarForSaleData with _$PostCarForSaleData {
  @jsonSerializable
  const factory PostCarForSaleData({
    required ID id,
    required String year,
    required String color,
    required String? distanceValue,
    required CarDistanceUnit unit,
    required PostBrandModel brand,
    required PostModelModel model,
  }) = _PostCarForSaleData;

  factory PostCarForSaleData.fromJson(Map<String, dynamic> json) =>
      _$PostCarForSaleDataFromJson(json);
}

@freezed
class PostCarForRentalData with _$PostCarForRentalData {
  @jsonSerializable
  const factory PostCarForRentalData() = _PostCarForRentalData;

  factory PostCarForRentalData.fromJson(Map<String, dynamic> json) =>
      _$PostCarForRentalDataFromJson(json);
}

@freezed
class PostSparePartsData with _$PostSparePartsData {
  @jsonSerializable
  const factory PostSparePartsData({
    required ID id,
    required String fromYear,
    required String toYear,
    required PostBrandModel brand,
    required PostModelModel model,
  }) = _PostSparePart;

  factory PostSparePartsData.fromJson(Map<String, dynamic> json) =>
      _$PostSparePartsDataFromJson(json);
}
