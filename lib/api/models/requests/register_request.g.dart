// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegisterRequestImpl _$$RegisterRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$RegisterRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$RegisterRequestImpl(
          name: $checkedConvert('name', (v) => v as String),
          email: $checkedConvert('email', (v) => v as String?),
          password: $checkedConvert('password', (v) => v as String),
          cPassword: $checkedConvert('c_password', (v) => v as String),
          phone: $checkedConvert('phone', (v) => v as String),
          userType: $checkedConvert(
              'user_type', (v) => $enumDecode(_$UserTypeEnumMap, v)),
          deviceId: $checkedConvert('device_id', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'cPassword': 'c_password',
        'userType': 'user_type',
        'deviceId': 'device_id'
      },
    );

Map<String, dynamic> _$$RegisterRequestImplToJson(
        _$RegisterRequestImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'password': instance.password,
      'c_password': instance.cPassword,
      'phone': instance.phone,
      'user_type': instance.userType.toJson(),
      'device_id': instance.deviceId,
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};

_$RegisterResponseImpl _$$RegisterResponseImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$RegisterResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$RegisterResponseImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          phone: $checkedConvert('phone', (v) => v as String),
          email: $checkedConvert('email', (v) => v as String?),
          otp: $checkedConvert('otp', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$RegisterResponseImplToJson(
        _$RegisterResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone': instance.phone,
      'email': instance.email,
      'otp': instance.otp,
    };
