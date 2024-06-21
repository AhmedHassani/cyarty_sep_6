// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateProfileResponseImpl _$$UpdateProfileResponseImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$UpdateProfileResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$UpdateProfileResponseImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          email: $checkedConvert('email', (v) => v as String?),
          phone: $checkedConvert('phone', (v) => v as String),
          userType: $checkedConvert(
              'user_type', (v) => $enumDecode(_$UserTypeEnumMap, v)),
          serviceType: $checkedConvert(
              'service_type',
              (v) => v == null
                  ? null
                  : LoginResponseServiceType.fromJson(
                      v as Map<String, dynamic>)),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : LoginResponseService.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {
        'userType': 'user_type',
        'serviceType': 'service_type'
      },
    );

Map<String, dynamic> _$$UpdateProfileResponseImplToJson(
        _$UpdateProfileResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'user_type': instance.userType.toJson(),
      'service_type': instance.serviceType?.toJson(),
      'service': instance.service?.toJson(),
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};
