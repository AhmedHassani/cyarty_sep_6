// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageTextRequestImpl _$$MessageTextRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$MessageTextRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$MessageTextRequestImpl(
          toUserId: $checkedConvert('to_user_id', (v) => (v as num).toInt()),
          message: $checkedConvert('message', (v) => v as String),
          $type: $checkedConvert('content_type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {'toUserId': 'to_user_id', r'$type': 'content_type'},
    );

Map<String, dynamic> _$$MessageTextRequestImplToJson(
        _$MessageTextRequestImpl instance) =>
    <String, dynamic>{
      'to_user_id': instance.toUserId,
      'message': instance.message,
      'content_type': instance.$type,
    };

_$MessageImageRequestImpl _$$MessageImageRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$MessageImageRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$MessageImageRequestImpl(
          toUserId: $checkedConvert('to_user_id', (v) => (v as num).toInt()),
          image: $checkedConvert(
              'image',
              (v) => const FileMultipartFileConvertor()
                  .fromJson(v as MultipartFile)),
          $type: $checkedConvert('content_type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {'toUserId': 'to_user_id', r'$type': 'content_type'},
    );

Map<String, dynamic> _$$MessageImageRequestImplToJson(
        _$MessageImageRequestImpl instance) =>
    <String, dynamic>{
      'to_user_id': instance.toUserId,
      'image': const FileMultipartFileConvertor().toJson(instance.image),
      'content_type': instance.$type,
    };
