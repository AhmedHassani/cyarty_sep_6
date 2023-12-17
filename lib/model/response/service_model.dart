import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "service_model.freezed.dart";
part "service_model.g.dart";

@freezed
class ServiceModel with _$ServiceModel {
  @jsonSerializable
  const factory ServiceModel({
    required ID id,
    required String name,
    required String? address,
    required String phone,
    required ID governorateId,
    required ID cityId,
    required ID userId,
    required ID serviceTypeId,
    required String? description,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ServiceModel;

  factory ServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceModelFromJson(json);
}
