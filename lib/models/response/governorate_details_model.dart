import "package:cyarty/models/id.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "governorate_details_model.freezed.dart";
part "governorate_details_model.g.dart";

@freezed
class GovernorateDetailsModel with _$GovernorateDetailsModel {
  @jsonSerializable
  const factory GovernorateDetailsModel({
    required ID id,
    required String name,
    required List<GovernorateDetailsCityModel> cities,
  }) = _GovernorateDetailsModel;

  factory GovernorateDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GovernorateDetailsModelFromJson(json);
}

@freezed
class GovernorateDetailsCityModel with _$GovernorateDetailsCityModel {
  @jsonSerializable
  const factory GovernorateDetailsCityModel({
    required ID id,
    required String name,
    required ID governorateId,
  }) = _GovernorateDetailsCityModel;

  factory GovernorateDetailsCityModel.fromJson(Map<String, dynamic> json) =>
      _$GovernorateDetailsCityModelFromJson(json);
}
