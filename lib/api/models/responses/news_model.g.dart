// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NewsModelImpl _$$NewsModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$NewsModelImpl',
      json,
      ($checkedConvert) {
        final val = _$NewsModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          title: $checkedConvert('title', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String?),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          fromUserId:
              $checkedConvert('from_user_id', (v) => (v as num).toInt()),
          toUserId: $checkedConvert('to_user_id', (v) => (v as num).toInt()),
          type:
              $checkedConvert('type', (v) => $enumDecode(_$NewsTypeEnumMap, v)),
          postId: $checkedConvert('post_id', (v) => (v as num?)?.toInt()),
          roomId: $checkedConvert('room_id', (v) => (v as num?)?.toInt()),
          sender: $checkedConvert('sender',
              (v) => NewsSenderModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {
        'createdAt': 'created_at',
        'fromUserId': 'from_user_id',
        'toUserId': 'to_user_id',
        'postId': 'post_id',
        'roomId': 'room_id'
      },
    );

Map<String, dynamic> _$$NewsModelImplToJson(_$NewsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'created_at': instance.createdAt.toIso8601String(),
      'from_user_id': instance.fromUserId,
      'to_user_id': instance.toUserId,
      'type': _$NewsTypeEnumMap[instance.type]!,
      'post_id': instance.postId,
      'room_id': instance.roomId,
      'sender': instance.sender.toJson(),
    };

const _$NewsTypeEnumMap = {
  NewsType.comment: 'comment',
  NewsType.message: 'message',
};

_$NewsSenderModelImpl _$$NewsSenderModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$NewsSenderModelImpl',
      json,
      ($checkedConvert) {
        final val = _$NewsSenderModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$NewsSenderModelImplToJson(
        _$NewsSenderModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
