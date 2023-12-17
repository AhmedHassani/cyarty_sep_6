import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "service_type_model.freezed.dart";
part "service_type_model.g.dart";

@freezed
class ServiceTypeModel with _$ServiceTypeModel {
  @jsonSerializable
  const factory ServiceTypeModel({
    required ID id,
    required String name,
  }) = _ServiceTypeModel;

  factory ServiceTypeModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceTypeModelFromJson(json);
}
