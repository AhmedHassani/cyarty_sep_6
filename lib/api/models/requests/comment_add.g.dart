// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_add.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentAddRequestImpl _$$CommentAddRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CommentAddRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$CommentAddRequestImpl(
          content: $checkedConvert('content', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$CommentAddRequestImplToJson(
        _$CommentAddRequestImpl instance) =>
    <String, dynamic>{
      'content': instance.content,
    };

_$CommentAddResponseImpl _$$CommentAddResponseImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CommentAddResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$CommentAddResponseImpl(
          content: $checkedConvert('content', (v) => v as String),
          postId: $checkedConvert('post_id', (v) => (v as num).toInt()),
          userId: $checkedConvert('user_id', (v) => (v as num).toInt()),
          updatedAt:
              $checkedConvert('updated_at', (v) => DateTime.parse(v as String)),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'postId': 'post_id',
        'userId': 'user_id',
        'updatedAt': 'updated_at',
        'createdAt': 'created_at'
      },
    );

Map<String, dynamic> _$$CommentAddResponseImplToJson(
        _$CommentAddResponseImpl instance) =>
    <String, dynamic>{
      'content': instance.content,
      'post_id': instance.postId,
      'user_id': instance.userId,
      'updated_at': instance.updatedAt.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'id': instance.id,
    };
