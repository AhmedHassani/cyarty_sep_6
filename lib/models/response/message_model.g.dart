// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageModelImpl _$$MessageModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$MessageModelImpl',
      json,
      ($checkedConvert) {
        final val = _$MessageModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          userFromId: $checkedConvert('user_from_id', (v) => v as int),
          userToId: $checkedConvert('user_to_id', (v) => v as int),
          roomId: $checkedConvert('room_id', (v) => v as int),
          contentType: $checkedConvert(
              'content_type', (v) => $enumDecode(_$MessageTypeEnumMap, v)),
          message: $checkedConvert('message', (v) => v as String),
          mediaPath: $checkedConvert('media_path', (v) => v as String?),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          updatedAt:
              $checkedConvert('updated_at', (v) => DateTime.parse(v as String)),
          from: $checkedConvert('from',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
          to: $checkedConvert('to',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {
        'userFromId': 'user_from_id',
        'userToId': 'user_to_id',
        'roomId': 'room_id',
        'contentType': 'content_type',
        'mediaPath': 'media_path',
        'createdAt': 'created_at',
        'updatedAt': 'updated_at'
      },
    );

Map<String, dynamic> _$$MessageModelImplToJson(_$MessageModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_from_id': instance.userFromId,
      'user_to_id': instance.userToId,
      'room_id': instance.roomId,
      'content_type': _$MessageTypeEnumMap[instance.contentType]!,
      'message': instance.message,
      'media_path': instance.mediaPath,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'from': instance.from.toJson(),
      'to': instance.to.toJson(),
    };

const _$MessageTypeEnumMap = {
  MessageType.text: 'text',
  MessageType.image: 'image',
};

_$MessageUserModelImpl _$$MessageUserModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MessageUserModelImpl(
      id: json['id'] as int,
      name: json['name'] as String,
    );

Map<String, dynamic> _$$MessageUserModelImplToJson(
        _$MessageUserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
