import "package:cyarty/models/id.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "room_model.freezed.dart";
part "room_model.g.dart";

@freezed
class RoomModel with _$RoomModel {
  @jsonSerializable
  factory RoomModel({
    required ID roomId,
    required ID userId,
    required String userName,
    required String? userImage,
  }) = _RoomModel;

  factory RoomModel.fromJson(Map<String, dynamic> json) =>
      _$RoomModelFromJson(json);
}
