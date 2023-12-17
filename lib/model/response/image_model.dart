import "package:cyarty/config/constant.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "image_model.freezed.dart";
part "image_model.g.dart";

@freezed
class ImageModel with _$ImageModel {
  const ImageModel._();

  @jsonSerializable
  const factory ImageModel({
    required ID id,
    required ID serviceId,
    required String imagePath,
  }) = _ImageModel;

  String get imageURL => getFullImageURL(imagePath);

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
}
