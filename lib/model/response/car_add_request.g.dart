// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_add_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CarForSalePostAddRequestImpl _$$CarForSalePostAddRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CarForSalePostAddRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$CarForSalePostAddRequestImpl(
          type: $checkedConvert('type', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          serviceTypeId: $checkedConvert('service_type_id',
              (v) => $enumDecode(_$CarServiceTypeEnumMap, v)),
          unit: $checkedConvert(
              'unit', (v) => $enumDecode(_$CarDistanceUnitEnumMap, v)),
          price: $checkedConvert('price', (v) => v as int),
          brandId: $checkedConvert('brand_id', (v) => v as int),
          modelId: $checkedConvert('model_id', (v) => v as int),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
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
        'phoneNumber': 'phone_number',
        'distanceValue': 'distance_value',
        'images': 'images[]'
      },
    );

Map<String, dynamic> _$$CarForSalePostAddRequestImplToJson(
        _$CarForSalePostAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'service_type_id': _$CarServiceTypeEnumMap[instance.serviceTypeId]!,
      'unit': _$CarDistanceUnitEnumMap[instance.unit]!,
      'price': instance.price,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'year': instance.year,
      'color': instance.color,
      'distance_value': instance.distanceValue,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
    };

const _$CarPerUnitEnumMap = {
  CarPerUnit.otp: 'otp',
  CarPerUnit.hour: 'hour',
  CarPerUnit.day: 'day',
  CarPerUnit.week: 'week',
  CarPerUnit.month: 'month',
  CarPerUnit.year: 'year',
};

const _$CarServiceTypeEnumMap = {
  CarServiceType.forSale: 1,
  CarServiceType.forRent: 2,
  CarServiceType.forExchange: 3,
  CarServiceType.spareParts: 4,
};

const _$CarDistanceUnitEnumMap = {
  CarDistanceUnit.km: 'km',
  CarDistanceUnit.mi: 'mi',
};

_$CarForRentalPostAddRequestImpl _$$CarForRentalPostAddRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CarForRentalPostAddRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$CarForRentalPostAddRequestImpl(
          type: $checkedConvert('type', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          year: $checkedConvert('year', (v) => v as int),
          color: $checkedConvert('color', (v) => v as String),
          serviceTypeId: $checkedConvert('service_type_id',
              (v) => $enumDecode(_$CarServiceTypeEnumMap, v)),
          price: $checkedConvert('price', (v) => v as int),
          brandId: $checkedConvert('brand_id', (v) => v as int),
          modelId: $checkedConvert('model_id', (v) => v as int),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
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
        'phoneNumber': 'phone_number',
        'images': 'images[]'
      },
    );

Map<String, dynamic> _$$CarForRentalPostAddRequestImplToJson(
        _$CarForRentalPostAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'year': instance.year,
      'color': instance.color,
      'service_type_id': _$CarServiceTypeEnumMap[instance.serviceTypeId]!,
      'price': instance.price,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
    };

_$CarSparePartsAddRequestImpl _$$CarSparePartsAddRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CarSparePartsAddRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$CarSparePartsAddRequestImpl(
          type: $checkedConvert('type', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          serviceTypeId: $checkedConvert('service_type_id',
              (v) => $enumDecode(_$CarServiceTypeEnumMap, v)),
          price: $checkedConvert('price', (v) => v as int),
          brandId: $checkedConvert('brand_id', (v) => v as int),
          modelId: $checkedConvert('model_id', (v) => v as int),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          fromYear: $checkedConvert('from_year', (v) => v as int),
          toYear: $checkedConvert('to_year', (v) => v as int),
          status: $checkedConvert(
              'status', (v) => $enumDecode(_$SparePartsTypeEnumMap, v)),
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
        'phoneNumber': 'phone_number',
        'fromYear': 'from_year',
        'toYear': 'to_year',
        'images': 'images[]'
      },
    );

Map<String, dynamic> _$$CarSparePartsAddRequestImplToJson(
        _$CarSparePartsAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'service_type_id': _$CarServiceTypeEnumMap[instance.serviceTypeId]!,
      'price': instance.price,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'from_year': instance.fromYear,
      'to_year': instance.toYear,
      'status': _$SparePartsTypeEnumMap[instance.status]!,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
    };

const _$SparePartsTypeEnumMap = {
  SparePartsType.newPart: 'new',
  SparePartsType.oldPart: 'old',
};
