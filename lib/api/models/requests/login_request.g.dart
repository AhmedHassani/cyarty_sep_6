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
          serviceId: $checkedConvert('service_id', (v) => v as String?),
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
        'storagePrefix': 'storage_prefix',
        'serviceId': 'service_id',
        'serviceType': 'service_type'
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
      'service_id': instance.serviceId,
      'service_type': instance.serviceType?.toJson(),
      'service': instance.service?.toJson(),
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};

_$LoginResponseServiceTypeImpl _$$LoginResponseServiceTypeImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$LoginResponseServiceTypeImpl',
      json,
      ($checkedConvert) {
        final val = _$LoginResponseServiceTypeImpl(
          id: $checkedConvert('id', (v) => v as int),
          nameEn: $checkedConvert('name', (v) => v as String),
          nameAr: $checkedConvert('name_ar', (v) => v as String),
          description: $checkedConvert('description', (v) => v as String),
          imagePath: $checkedConvert('image_path', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'nameEn': 'name',
        'nameAr': 'name_ar',
        'imagePath': 'image_path'
      },
    );

Map<String, dynamic> _$$LoginResponseServiceTypeImplToJson(
        _$LoginResponseServiceTypeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.nameEn,
      'name_ar': instance.nameAr,
      'description': instance.description,
      'image_path': instance.imagePath,
    };

_$LoginResponseServiceImpl _$$LoginResponseServiceImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$LoginResponseServiceImpl',
      json,
      ($checkedConvert) {
        final val = _$LoginResponseServiceImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          phone: $checkedConvert('phone', (v) => v as String),
          governorateId: $checkedConvert('governorate_id', (v) => v as int),
          cityId: $checkedConvert('city_id', (v) => v as int),
          userId: $checkedConvert('user_id', (v) => v as int),
          serviceTypeId: $checkedConvert('service_type_id', (v) => v as int),
          description: $checkedConvert('description', (v) => v as String?),
          images: $checkedConvert('images',
              (v) => (v as List<dynamic>).map((e) => e as String).toList()),
        );
        return val;
      },
      fieldKeyMap: const {
        'governorateId': 'governorate_id',
        'cityId': 'city_id',
        'userId': 'user_id',
        'serviceTypeId': 'service_type_id'
      },
    );

Map<String, dynamic> _$$LoginResponseServiceImplToJson(
        _$LoginResponseServiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'phone': instance.phone,
      'governorate_id': instance.governorateId,
      'city_id': instance.cityId,
      'user_id': instance.userId,
      'service_type_id': instance.serviceTypeId,
      'description': instance.description,
      'images': instance.images,
    };
