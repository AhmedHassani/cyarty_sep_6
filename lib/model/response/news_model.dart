import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "news_model.freezed.dart";
part "news_model.g.dart";

@JsonEnum()
enum NewsType {
  @JsonValue("comment")
  comment,
  @JsonValue("message")
  message,
}

@freezed
class NewsModel with _$NewsModel {
  @jsonSerializable
  const factory NewsModel({
    required ID id,
    required String title,
    required String? content,
    required DateTime createdAt,
    required ID fromUserId,
    required ID toUserId,
    required NewsType type,
    required ID postId,
    required ID roomId,
    required NewsSenderModel sender,
  }) = _NewsModel;

  factory NewsModel.fromJson(Map<String, dynamic> json) =>
      _$NewsModelFromJson(json);
}

@freezed
class NewsSenderModel with _$NewsSenderModel {
  @jsonSerializable
  const factory NewsSenderModel({
    required ID id,
    required String name,
  }) = _NewsSenderModel;

  factory NewsSenderModel.fromJson(Map<String, dynamic> json) =>
      _$NewsSenderModelFromJson(json);
}
