// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_add_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CarAddRequestImpl _$$CarAddRequestImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CarAddRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$CarAddRequestImpl(
          type: $checkedConvert('type', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarDistanceUnitEnumMap, v)),
          serviceTypeId: $checkedConvert('service_type_id', (v) => v as int),
          unit: $checkedConvert(
              'unit', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          price: $checkedConvert('price', (v) => v as int),
          brandId: $checkedConvert('brand_id', (v) => v as int),
          modelId: $checkedConvert('model_id', (v) => v as int),
          year: $checkedConvert('year', (v) => v as int),
          color: $checkedConvert('color', (v) => v as String),
          distanceValue: $checkedConvert('distance_value', (v) => v as int),
          images: $checkedConvert(
              'images[]',
              (v) => (v as List<dynamic>)
                  .map((e) => const FileMultipartFileConvertor()
                      .fromJson(e as MultipartFile))
                  .toList()),
        );
        return val;
      },
      fieldKeyMap: const {
        'serviceTypeId': 'service_type_id',
        'brandId': 'brand_id',
        'modelId': 'model_id',
        'distanceValue': 'distance_value',
        'images': 'images[]'
      },
    );

Map<String, dynamic> _$$CarAddRequestImplToJson(_$CarAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'content': instance.content,
      'per': _$CarDistanceUnitEnumMap[instance.per]!,
      'service_type_id': instance.serviceTypeId,
      'unit': _$CarPerUnitEnumMap[instance.unit]!,
      'price': instance.price,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'year': instance.year,
      'color': instance.color,
      'distance_value': instance.distanceValue,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
    };

const _$CarDistanceUnitEnumMap = {
  CarDistanceUnit.km: 'km',
  CarDistanceUnit.mi: 'mi',
};

const _$CarPerUnitEnumMap = {
  CarPerUnit.otp: 'otp',
  CarPerUnit.hour: 'hour',
  CarPerUnit.day: 'day',
  CarPerUnit.week: 'week',
  CarPerUnit.month: 'month',
  CarPerUnit.year: 'year',
};
