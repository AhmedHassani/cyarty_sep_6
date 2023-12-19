// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileUpdateRequestImpl _$$ProfileUpdateRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfileUpdateRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfileUpdateRequestImpl(
          name: $checkedConvert('name', (v) => v as String),
          serviceName: $checkedConvert('service_name', (v) => v as String),
          serviceGovernorateId:
              $checkedConvert('service_governorate_id', (v) => v as String),
          serviceCityId: $checkedConvert('service_city_id', (v) => v as String),
          serviceAddress:
              $checkedConvert('service_address', (v) => v as String),
          serviceDescription:
              $checkedConvert('service_description', (v) => v as String),
          serviceTypeId: $checkedConvert('service_type_id', (v) => v as String),
          servicePhone: $checkedConvert('service_phone', (v) => v as String),
          serviceImages: $checkedConvert(
              'service_images',
              (v) => (v as List<dynamic>)
                  .map((e) => const FileMultipartFileConvertor()
                      .fromJson(e as MultipartFile))
                  .toList()),
        );
        return val;
      },
      fieldKeyMap: const {
        'serviceName': 'service_name',
        'serviceGovernorateId': 'service_governorate_id',
        'serviceCityId': 'service_city_id',
        'serviceAddress': 'service_address',
        'serviceDescription': 'service_description',
        'serviceTypeId': 'service_type_id',
        'servicePhone': 'service_phone',
        'serviceImages': 'service_images'
      },
    );

Map<String, dynamic> _$$ProfileUpdateRequestImplToJson(
        _$ProfileUpdateRequestImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'service_name': instance.serviceName,
      'service_governorate_id': instance.serviceGovernorateId,
      'service_city_id': instance.serviceCityId,
      'service_address': instance.serviceAddress,
      'service_description': instance.serviceDescription,
      'service_type_id': instance.serviceTypeId,
      'service_phone': instance.servicePhone,
      'service_images': instance.serviceImages
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
    };
