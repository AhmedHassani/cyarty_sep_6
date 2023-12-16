import "package:cyarty/config/user_type.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "comments.freezed.dart";
part "comments.g.dart";

@freezed
class CommentModel with _$CommentModel {
  @jsonSerializable
  const factory CommentModel({
    required ID? id,
    required String? content,
    required DateTime commentedAt,
    required CommentUserModel? user,
  }) = _CommentModel;

  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);
}

@freezed
class CommentUserModel with _$CommentUserModel {
  @jsonSerializable
  factory CommentUserModel({
    required int? id,
    required String? name,
    required UserType? userType,
    required List? images,
  }) = _CommentUserModel;

  factory CommentUserModel.fromJson(Map<String, dynamic> json) =>
      _$CommentUserModelFromJson(json);
}
