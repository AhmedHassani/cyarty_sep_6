import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

import "../id.dart";

part "comment_add.freezed.dart";
part "comment_add.g.dart";

@freezed
class CommentAddRequest with _$CommentAddRequest {
  @jsonSerializable
  const factory CommentAddRequest({
    required String content,
  }) = _CommentAddRequest;

  factory CommentAddRequest.fromJson(Map<String, dynamic> json) =>
      _$CommentAddRequestFromJson(json);
}

@freezed
class CommentAddResponse with _$CommentAddResponse {
  @jsonSerializable
  const factory CommentAddResponse({
    required String content,
    required ID postId,
    required ID userId,
    required DateTime updatedAt,
    required DateTime createdAt,
    required ID id,
  }) = _CommentAddResponse;

  factory CommentAddResponse.fromJson(Map<String, dynamic> json) =>
      _$CommentAddResponseFromJson(json);
}
