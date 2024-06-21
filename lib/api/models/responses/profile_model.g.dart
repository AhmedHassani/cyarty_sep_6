// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileModelImpl _$$ProfileModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfileModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfileModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          token: $checkedConvert('token', (v) => v as String?),
          name: $checkedConvert('name', (v) => v as String),
          type:
              $checkedConvert('type', (v) => $enumDecode(_$UserTypeEnumMap, v)),
          phone: $checkedConvert('phone', (v) => v as String),
          email: $checkedConvert('email', (v) => v as String?),
          images: $checkedConvert('images',
              (v) => (v as List<dynamic>).map((e) => e as String).toList()),
          serviceType: $checkedConvert(
              'service_type',
              (v) => v == null
                  ? null
                  : ProfileServiceTypeModel.fromJson(
                      v as Map<String, dynamic>)),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : ProfileServiceModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'serviceType': 'service_type'},
    );

Map<String, dynamic> _$$ProfileModelImplToJson(_$ProfileModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'token': instance.token,
      'name': instance.name,
      'type': instance.type.toJson(),
      'phone': instance.phone,
      'email': instance.email,
      'images': instance.images,
      'service_type': instance.serviceType?.toJson(),
      'service': instance.service?.toJson(),
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};

_$ProfileServiceTypeModelImpl _$$ProfileServiceTypeModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfileServiceTypeModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfileServiceTypeModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String?),
          description: $checkedConvert('description', (v) => v as String?),
          imagePath: $checkedConvert('image_path', (v) => v as String?),
          pivot: $checkedConvert(
              'pivot',
              (v) => v == null
                  ? null
                  : ProfilePivotModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'imagePath': 'image_path'},
    );

Map<String, dynamic> _$$ProfileServiceTypeModelImplToJson(
        _$ProfileServiceTypeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'image_path': instance.imagePath,
      'pivot': instance.pivot?.toJson(),
    };

_$ProfilePivotModelImpl _$$ProfilePivotModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfilePivotModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfilePivotModelImpl(
          userId: $checkedConvert('user_id', (v) => (v as num?)?.toInt()),
          serviceId: $checkedConvert('service_id', (v) => (v as num?)?.toInt()),
        );
        return val;
      },
      fieldKeyMap: const {'userId': 'user_id', 'serviceId': 'service_id'},
    );

Map<String, dynamic> _$$ProfilePivotModelImplToJson(
        _$ProfilePivotModelImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'service_id': instance.serviceId,
    };

_$ProfileServiceModelImpl _$$ProfileServiceModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfileServiceModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfileServiceModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String?),
          address: $checkedConvert('address', (v) => v as String?),
          phone: $checkedConvert('phone', (v) => v as String?),
          governorateId:
              $checkedConvert('governorate_id', (v) => (v as num?)?.toInt()),
          cityId: $checkedConvert('city_id', (v) => (v as num?)?.toInt()),
          userId: $checkedConvert('user_id', (v) => (v as num?)?.toInt()),
          serviceTypeId:
              $checkedConvert('service_type_id', (v) => (v as num?)?.toInt()),
          description: $checkedConvert('description', (v) => v as String?),
          createdAt: $checkedConvert('created_at', (v) => v as String?),
          updatedAt: $checkedConvert('updated_at', (v) => v as String?),
          images: $checkedConvert(
              'images',
              (v) => (v as List<dynamic>?)
                  ?.map((e) => ProfileServiceImagesModel.fromJson(
                      e as Map<String, dynamic>))
                  .toList()),
        );
        return val;
      },
      fieldKeyMap: const {
        'governorateId': 'governorate_id',
        'cityId': 'city_id',
        'userId': 'user_id',
        'serviceTypeId': 'service_type_id',
        'createdAt': 'created_at',
        'updatedAt': 'updated_at'
      },
    );

Map<String, dynamic> _$$ProfileServiceModelImplToJson(
        _$ProfileServiceModelImpl instance) =>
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
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'images': instance.images?.map((e) => e.toJson()).toList(),
    };

_$ProfileServiceImagesModelImpl _$$ProfileServiceImagesModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfileServiceImagesModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfileServiceImagesModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          serviceId: $checkedConvert('service_id', (v) => (v as num).toInt()),
          imagePath: $checkedConvert('image_path', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {'serviceId': 'service_id', 'imagePath': 'image_path'},
    );

Map<String, dynamic> _$$ProfileServiceImagesModelImplToJson(
        _$ProfileServiceImagesModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'service_id': instance.serviceId,
      'image_path': instance.imagePath,
    };
