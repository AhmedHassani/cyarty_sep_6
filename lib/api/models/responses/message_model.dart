import 'package:cyarty/common_lib.dart';
import "package:freezed_annotation/freezed_annotation.dart";

part "message_model.freezed.dart";
part "message_model.g.dart";

mixin MessageModelMixin {
  ID get id;
  ID get roomId;
  DateTime get createdAt;
  DateTime get updatedAt;
  MessageUserModel get from;
  MessageUserModel get to;
}

@Freezed(
  unionKey: "content_type",
  fallbackUnion: "fallback",
)
class MessageModel with _$MessageModel, MessageModelMixin {
  const MessageModel._();
  @jsonSerializable
  const factory MessageModel.text({
    required ID id,
    required ID roomId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required MessageUserModel from,
    required MessageUserModel to,
    required String message,
  }) = MessageTextModel;

  @jsonSerializable
  const factory MessageModel.image({
    required ID id,
    required ID roomId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required MessageUserModel from,
    required MessageUserModel to,
    required String mediaPath,
  }) = MessageImageModel;

  @jsonSerializable
  const factory MessageModel.fallback({
    required ID id,
    required ID roomId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required MessageUserModel from,
    required MessageUserModel to,
  }) = MessageFallbackModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}

extension MessageImageModelX on MessageImageModel {
  String get image => ApiClient.getFullImageURL(mediaPath);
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
