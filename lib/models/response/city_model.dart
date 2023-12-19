import "package:cyarty/models/id.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "city_model.freezed.dart";
part "city_model.g.dart";

@freezed
class CityModel with _$CityModel {
  @jsonSerializable
  const factory CityModel({
    required ID id,
    required String name,
  }) = _CityModel;

  factory CityModel.fromJson(Map<String, dynamic> json) =>
      _$CityModelFromJson(json);
}
