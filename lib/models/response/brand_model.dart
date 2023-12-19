import "package:cyarty/models/id.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "brand_model.freezed.dart";
part "brand_model.g.dart";

@freezed
class BrandModel with _$BrandModel {
  @jsonSerializable
  const factory BrandModel({
    required ID id,
    required String name,
    @Default([]) List<CarModelsModel> models,
  }) = _BrandModel;

  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      _$BrandModelFromJson(json);
}

@freezed
class CarModelsModel with _$CarModelsModel {
  @jsonSerializable
  const factory CarModelsModel({
    required ID id,
    required String name,
    required ID brandId,
  }) = _CarModelsModel;

  factory CarModelsModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelsModelFromJson(json);
}
