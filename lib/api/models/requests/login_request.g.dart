// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginRequestImpl _$$LoginRequestImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$LoginRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$LoginRequestImpl(
          phone: $checkedConvert('phone', (v) => v as String),
          password: $checkedConvert('password', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$LoginRequestImplToJson(_$LoginRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'password': instance.password,
    };

_$LoginResponseImpl _$$LoginResponseImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$LoginResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$LoginResponseImpl(
          id: $checkedConvert('id', (v) => v as int),
          token: $checkedConvert('token', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          type:
              $checkedConvert('type', (v) => $enumDecode(_$UserTypeEnumMap, v)),
          phone: $checkedConvert('phone', (v) => v as String),
          email: $checkedConvert('email', (v) => v as String?),
          storagePrefix: $checkedConvert('storage_prefix', (v) => v as String?),
          images: $checkedConvert('images',
              (v) => (v as List<dynamic>).map((e) => e as String).toList()),
          serviceType: $checkedConvert('service_type', (v) => v as String?),
          serviceId: $checkedConvert('service_id', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'storagePrefix': 'storage_prefix',
        'serviceType': 'service_type',
        'serviceId': 'service_id'
      },
    );

Map<String, dynamic> _$$LoginResponseImplToJson(_$LoginResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'token': instance.token,
      'name': instance.name,
      'type': instance.type.toJson(),
      'phone': instance.phone,
      'email': instance.email,
      'storage_prefix': instance.storagePrefix,
      'images': instance.images,
      'service_type': instance.serviceType,
      'service_id': instance.serviceId,
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};
