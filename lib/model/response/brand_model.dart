import "package:cyarty/model/id.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "brand_model.freezed.dart";
part "brand_model.g.dart";

@freezed
class BrandModel with _$BrandModel {
  static const BrandModel fake = BrandModel(id: 1, name: "name", models: []);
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
  static const CarModelsModel fake =
      CarModelsModel(id: 1, name: "name", brandId: 1);
  @jsonSerializable
  const factory CarModelsModel({
    required ID id,
    required String name,
    required ID brandId,
  }) = _CarModelsModel;

  factory CarModelsModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelsModelFromJson(json);
}
