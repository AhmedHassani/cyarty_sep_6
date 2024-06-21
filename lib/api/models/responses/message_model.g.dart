// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageTextModelImpl _$$MessageTextModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$MessageTextModelImpl',
      json,
      ($checkedConvert) {
        final val = _$MessageTextModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          roomId: $checkedConvert('room_id', (v) => (v as num).toInt()),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          updatedAt:
              $checkedConvert('updated_at', (v) => DateTime.parse(v as String)),
          from: $checkedConvert('from',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
          to: $checkedConvert('to',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
          message: $checkedConvert('message', (v) => v as String),
          $type: $checkedConvert('content_type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'roomId': 'room_id',
        'createdAt': 'created_at',
        'updatedAt': 'updated_at',
        r'$type': 'content_type'
      },
    );

Map<String, dynamic> _$$MessageTextModelImplToJson(
        _$MessageTextModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'from': instance.from.toJson(),
      'to': instance.to.toJson(),
      'message': instance.message,
      'content_type': instance.$type,
    };

_$MessageImageModelImpl _$$MessageImageModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$MessageImageModelImpl',
      json,
      ($checkedConvert) {
        final val = _$MessageImageModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          roomId: $checkedConvert('room_id', (v) => (v as num).toInt()),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          updatedAt:
              $checkedConvert('updated_at', (v) => DateTime.parse(v as String)),
          from: $checkedConvert('from',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
          to: $checkedConvert('to',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
          mediaPath: $checkedConvert('media_path', (v) => v as String),
          $type: $checkedConvert('content_type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'roomId': 'room_id',
        'createdAt': 'created_at',
        'updatedAt': 'updated_at',
        'mediaPath': 'media_path',
        r'$type': 'content_type'
      },
    );

Map<String, dynamic> _$$MessageImageModelImplToJson(
        _$MessageImageModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'from': instance.from.toJson(),
      'to': instance.to.toJson(),
      'media_path': instance.mediaPath,
      'content_type': instance.$type,
    };

_$MessageFallbackModelImpl _$$MessageFallbackModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$MessageFallbackModelImpl',
      json,
      ($checkedConvert) {
        final val = _$MessageFallbackModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          roomId: $checkedConvert('room_id', (v) => (v as num).toInt()),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          updatedAt:
              $checkedConvert('updated_at', (v) => DateTime.parse(v as String)),
          from: $checkedConvert('from',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
          to: $checkedConvert('to',
              (v) => MessageUserModel.fromJson(v as Map<String, dynamic>)),
          $type: $checkedConvert('content_type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'roomId': 'room_id',
        'createdAt': 'created_at',
        'updatedAt': 'updated_at',
        r'$type': 'content_type'
      },
    );

Map<String, dynamic> _$$MessageFallbackModelImplToJson(
        _$MessageFallbackModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'from': instance.from.toJson(),
      'to': instance.to.toJson(),
      'content_type': instance.$type,
    };

_$MessageUserModelImpl _$$MessageUserModelImplFromJson(
        Map<String, dynamic> json) =>
    _$MessageUserModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$MessageUserModelImplToJson(
        _$MessageUserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
