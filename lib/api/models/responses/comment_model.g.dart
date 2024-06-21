// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommentModelImpl _$$CommentModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CommentModelImpl',
      json,
      ($checkedConvert) {
        final val = _$CommentModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          content: $checkedConvert('content', (v) => v as String?),
          commentedAt: $checkedConvert(
              'commented_at', (v) => DateTime.parse(v as String)),
          user: $checkedConvert(
              'user',
              (v) => v == null
                  ? null
                  : CommentUserModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'commentedAt': 'commented_at'},
    );

Map<String, dynamic> _$$CommentModelImplToJson(_$CommentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'commented_at': instance.commentedAt.toIso8601String(),
      'user': instance.user?.toJson(),
    };

_$CommentUserModelImpl _$$CommentUserModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CommentUserModelImpl',
      json,
      ($checkedConvert) {
        final val = _$CommentUserModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String?),
          userType: $checkedConvert(
              'user_type', (v) => $enumDecodeNullable(_$UserTypeEnumMap, v)),
          images: $checkedConvert('images', (v) => v as List<dynamic>?),
        );
        return val;
      },
      fieldKeyMap: const {'userType': 'user_type'},
    );

Map<String, dynamic> _$$CommentUserModelImplToJson(
        _$CommentUserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'user_type': instance.userType?.toJson(),
      'images': instance.images,
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};
