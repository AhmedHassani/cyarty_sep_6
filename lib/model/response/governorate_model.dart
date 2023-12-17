import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "governorate_model.freezed.dart";
part "governorate_model.g.dart";

@freezed
class GovernorateModel with _$GovernorateModel {
  @jsonSerializable
  const factory GovernorateModel({
    required ID id,
    required String name,
  }) = _GovernorateModel;

  factory GovernorateModel.fromJson(Map<String, dynamic> json) =>
      _$GovernorateModelFromJson(json);
}
