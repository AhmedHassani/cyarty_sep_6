import "package:cyarty/models/id.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "city_model.dart";
import "governorate_model.dart";
import "image_model.dart";
import "service_type_model.dart";

part "services_model.freezed.dart";
part "services_model.g.dart";

@freezed
class ServiceDetailsModel with _$ServiceDetailsModel {
  @jsonSerializable
  const factory ServiceDetailsModel({
    required ID id,
    required String name,
    required String? address,
    required String phone,
    required String? description,
    required ID serviceTypeId,
    required ID governorateId,
    required ID cityId,
    required ServiceTypeModel serviceType,
    required List<ImageModel> images,
    required GovernorateModel governorate,
    required CityModel city,
  }) = _ServiceDetailsModel;

  factory ServiceDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceDetailsModelFromJson(json);
}
