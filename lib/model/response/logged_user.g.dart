// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logged_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoggedUserImpl _$$LoggedUserImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$LoggedUserImpl',
      json,
      ($checkedConvert) {
        final val = _$LoggedUserImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          email: $checkedConvert('email', (v) => v as String?),
          phone: $checkedConvert('phone', (v) => v as String),
          userType: $checkedConvert(
              'user_type', (v) => $enumDecode(_$UserTypeEnumMap, v)),
          imagePath: $checkedConvert('image_path', (v) => v as String?),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : ServiceModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'userType': 'user_type', 'imagePath': 'image_path'},
    );

Map<String, dynamic> _$$LoggedUserImplToJson(_$LoggedUserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'user_type': instance.userType.toJson(),
      'image_path': instance.imagePath,
      'service': instance.service?.toJson(),
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};
