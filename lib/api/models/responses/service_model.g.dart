// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceModelImpl _$$ServiceModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ServiceModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ServiceModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          phone: $checkedConvert('phone', (v) => v as String),
          governorateId:
              $checkedConvert('governorate_id', (v) => (v as num).toInt()),
          cityId: $checkedConvert('city_id', (v) => (v as num).toInt()),
          userId: $checkedConvert('user_id', (v) => (v as num).toInt()),
          serviceTypeId:
              $checkedConvert('service_type_id', (v) => (v as num).toInt()),
          description: $checkedConvert('description', (v) => v as String?),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          updatedAt:
              $checkedConvert('updated_at', (v) => DateTime.parse(v as String)),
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

Map<String, dynamic> _$$ServiceModelImplToJson(_$ServiceModelImpl instance) =>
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
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
