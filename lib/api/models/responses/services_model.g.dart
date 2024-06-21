// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceDetailsModelImpl _$$ServiceDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ServiceDetailsModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ServiceDetailsModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          phone: $checkedConvert('phone', (v) => v as String),
          description: $checkedConvert('description', (v) => v as String?),
          serviceTypeId:
              $checkedConvert('service_type_id', (v) => (v as num).toInt()),
          governorateId:
              $checkedConvert('governorate_id', (v) => (v as num).toInt()),
          cityId: $checkedConvert('city_id', (v) => (v as num).toInt()),
          serviceType: $checkedConvert('service_type',
              (v) => ServiceTypeModel.fromJson(v as Map<String, dynamic>)),
          images: $checkedConvert(
              'images',
              (v) => (v as List<dynamic>)
                  .map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
                  .toList()),
          governorate: $checkedConvert('governorate',
              (v) => GovernorateModel.fromJson(v as Map<String, dynamic>)),
          city: $checkedConvert(
              'city', (v) => CityModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {
        'serviceTypeId': 'service_type_id',
        'governorateId': 'governorate_id',
        'cityId': 'city_id',
        'serviceType': 'service_type'
      },
    );

Map<String, dynamic> _$$ServiceDetailsModelImplToJson(
        _$ServiceDetailsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'phone': instance.phone,
      'description': instance.description,
      'service_type_id': instance.serviceTypeId,
      'governorate_id': instance.governorateId,
      'city_id': instance.cityId,
      'service_type': instance.serviceType.toJson(),
      'images': instance.images.map((e) => e.toJson()).toList(),
      'governorate': instance.governorate.toJson(),
      'city': instance.city.toJson(),
    };
