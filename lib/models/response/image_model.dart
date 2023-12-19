import "package:cyarty/api/network_manager.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "../id.dart";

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

  String get imageURL => ApiClient.getFullImageURL(imagePath);

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
}
