import 'package:cross_file/cross_file.dart';
import 'package:cyarty/api/json_serializable.dart';
import 'package:cyarty/api/models/id.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_request.freezed.dart';
part 'message_request.g.dart';

mixin _MessageRequestMixin {
  ID get toUserId;
}

@Freezed(
  unionKey: "content_type",
)
class MessageRequest with _$MessageRequest, _MessageRequestMixin {
  @jsonSerializable
  const factory MessageRequest.text({
    required ID toUserId,
    required String message,
  }) = MessageTextRequest;

  @jsonSerializable
  const factory MessageRequest.image({
    required ID toUserId,
    required XFile image,
  }) = MessageImageRequest;

  factory MessageRequest.fromJson(Map<String, dynamic> json) =>
      _$MessageRequestFromJson(json);
}
