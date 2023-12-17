// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServicesModelImpl _$$ServicesModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ServicesModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ServicesModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          phone: $checkedConvert('phone', (v) => v as String),
          description: $checkedConvert('description', (v) => v as String?),
          serviceType: $checkedConvert(
              'service_type', (v) => ServiceType.fromJson(v as String)),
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
      fieldKeyMap: const {'serviceType': 'service_type'},
    );

Map<String, dynamic> _$$ServicesModelImplToJson(_$ServicesModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'phone': instance.phone,
      'description': instance.description,
      'service_type': instance.serviceType.toJson(),
      'images': instance.images.map((e) => e.toJson()).toList(),
      'governorate': instance.governorate.toJson(),
      'city': instance.city.toJson(),
    };
