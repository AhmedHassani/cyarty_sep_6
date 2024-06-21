// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileUpdateRequestVendorImpl _$$ProfileUpdateRequestVendorImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfileUpdateRequestVendorImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfileUpdateRequestVendorImpl(
          name: $checkedConvert('name', (v) => v as String),
          serviceName: $checkedConvert('service_name', (v) => v as String),
          serviceGovernorateId: $checkedConvert(
              'service_governorate_id', (v) => (v as num).toInt()),
          serviceCityId:
              $checkedConvert('service_city_id', (v) => (v as num).toInt()),
          serviceTypeId:
              $checkedConvert('service_type_id', (v) => (v as num).toInt()),
          serviceAddress:
              $checkedConvert('service_address', (v) => v as String),
          serviceDescription:
              $checkedConvert('service_description', (v) => v as String),
          servicePhone: $checkedConvert('service_phone', (v) => v as String),
          serviceImages: $checkedConvert(
              'serviceImages[]',
              (v) => (v as List<dynamic>)
                  .map((e) => const FileMultipartFileConvertor()
                      .fromJson(e as MultipartFile))
                  .toList()),
          $type: $checkedConvert('type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'serviceName': 'service_name',
        'serviceGovernorateId': 'service_governorate_id',
        'serviceCityId': 'service_city_id',
        'serviceTypeId': 'service_type_id',
        'serviceAddress': 'service_address',
        'serviceDescription': 'service_description',
        'servicePhone': 'service_phone',
        'serviceImages': 'serviceImages[]',
        r'$type': 'type'
      },
    );

Map<String, dynamic> _$$ProfileUpdateRequestVendorImplToJson(
        _$ProfileUpdateRequestVendorImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'service_name': instance.serviceName,
      'service_governorate_id': instance.serviceGovernorateId,
      'service_city_id': instance.serviceCityId,
      'service_type_id': instance.serviceTypeId,
      'service_address': instance.serviceAddress,
      'service_description': instance.serviceDescription,
      'service_phone': instance.servicePhone,
      'serviceImages[]': instance.serviceImages
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
      'type': instance.$type,
    };

_$ProfileUpdateRequestCustomerImpl _$$ProfileUpdateRequestCustomerImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ProfileUpdateRequestCustomerImpl',
      json,
      ($checkedConvert) {
        final val = _$ProfileUpdateRequestCustomerImpl(
          name: $checkedConvert('name', (v) => v as String),
          $type: $checkedConvert('type', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {r'$type': 'type'},
    );

Map<String, dynamic> _$$ProfileUpdateRequestCustomerImplToJson(
        _$ProfileUpdateRequestCustomerImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.$type,
    };
