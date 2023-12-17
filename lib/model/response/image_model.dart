import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "image_model.freezed.dart";
part "image_model.g.dart";

@freezed
class ImageModel with _$ImageModel {
  @jsonSerializable
  const factory ImageModel({
    required ID serviceID,
    required String imagePath,
  }) = _ImageModel;

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
}
