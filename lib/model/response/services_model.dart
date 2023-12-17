import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/city_model.dart";
import "package:cyarty/model/response/governorate_model.dart";
import "package:cyarty/model/response/image_model.dart";
import "package:cyarty/model/response/service_type.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "services_model.freezed.dart";
part "services_model.g.dart";

@freezed
class ServicesModel with _$ServicesModel {
  @jsonSerializable
  const factory ServicesModel({
    required int id,
    required String name,
    required String? address,
    required String phone,
    required String? description,
    required ServiceType serviceType,
    required List<ImageModel> images,
    required GovernorateModel governorate,
    required CityModel city,
  }) = _ServicesModel;

  factory ServicesModel.fromJson(Map<String, dynamic> json) =>
      _$ServicesModelFromJson(json);
}
