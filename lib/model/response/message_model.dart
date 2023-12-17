import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:faker/faker.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "message_model.freezed.dart";
part "message_model.g.dart";

enum MessageType { text, image }

@freezed
class MessageModel with _$MessageModel {
  const MessageModel._();
  @jsonSerializable
  const factory MessageModel({
    required ID id,
    required ID userFromId,
    required ID userToId,
    required ID roomId,
    required MessageType contentType,
    required String message,
    required String? mediaPath,
    required DateTime createdAt,
    required DateTime updatedAt,
    required MessageUserModel from,
    required MessageUserModel to,
  }) = _MessageModel;

  String get image {
    return faker.image.image(
      keywords: ["nature", "water", "mountain", "forest", "sky"],
      random: true,
    );
    // return getFullImageURL(mediaPath!);
  }

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}

@freezed
class MessageUserModel with _$MessageUserModel {
  factory MessageUserModel({
    required ID id,
    required String name,
  }) = _MessageUserModel;

  factory MessageUserModel.fromJson(Map<String, dynamic> json) =>
      _$MessageUserModelFromJson(json);
}
