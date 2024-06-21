// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomModelImpl _$$RoomModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$RoomModelImpl',
      json,
      ($checkedConvert) {
        final val = _$RoomModelImpl(
          roomId: $checkedConvert('room_id', (v) => (v as num).toInt()),
          userId: $checkedConvert('user_id', (v) => (v as num).toInt()),
          userName: $checkedConvert('user_name', (v) => v as String),
          userImage: $checkedConvert('user_image', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'roomId': 'room_id',
        'userId': 'user_id',
        'userName': 'user_name',
        'userImage': 'user_image'
      },
    );

Map<String, dynamic> _$$RoomModelImplToJson(_$RoomModelImpl instance) =>
    <String, dynamic>{
      'room_id': instance.roomId,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_image': instance.userImage,
    };
