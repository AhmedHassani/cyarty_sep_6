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
          type: $checkedConvert('type', (v) => v as String? ?? "supply"),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          unit: $checkedConvert(
              'unit', (v) => $enumDecode(_$CarDistanceUnitEnumMap, v)),
          price: $checkedConvert('price', (v) => (v as num).toInt()),
          brandId: $checkedConvert('brand_id', (v) => (v as num).toInt()),
          modelId: $checkedConvert('model_id', (v) => (v as num).toInt()),
          year: $checkedConvert('year', (v) => (v as num).toInt()),
          color: $checkedConvert('color', (v) => v as String),
          distanceValue:
              $checkedConvert('distance_value', (v) => (v as num).toInt()),
          images: $checkedConvert(
              'images[]',
              (v) => (v as List<dynamic>)
                  .map((e) => const FileMultipartFileConvertor()
                      .fromJson(e as MultipartFile))
                  .toList()),
          $type: $checkedConvert('service_type_id', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'brandId': 'brand_id',
        'modelId': 'model_id',
        'distanceValue': 'distance_value',
        'images': 'images[]',
        r'$type': 'service_type_id'
      },
    );

Map<String, dynamic> _$$CarForSalePostAddRequestImplToJson(
        _$CarForSalePostAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'unit': _$CarDistanceUnitEnumMap[instance.unit]!,
      'price': instance.price,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'year': instance.year,
      'color': instance.color,
      'distance_value': instance.distanceValue,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
      'service_type_id': instance.$type,
    };

const _$CarPerUnitEnumMap = {
  CarPerUnit.otp: 'otp',
  CarPerUnit.hour: 'hour',
  CarPerUnit.day: 'day',
  CarPerUnit.week: 'week',
  CarPerUnit.month: 'month',
  CarPerUnit.year: 'year',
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
          type: $checkedConvert('type', (v) => v as String? ?? "supply"),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          year: $checkedConvert('year', (v) => (v as num).toInt()),
          color: $checkedConvert('color', (v) => v as String),
          price: $checkedConvert('price', (v) => (v as num).toInt()),
          brandId: $checkedConvert('brand_id', (v) => (v as num).toInt()),
          modelId: $checkedConvert('model_id', (v) => (v as num).toInt()),
          images: $checkedConvert(
              'images[]',
              (v) => (v as List<dynamic>)
                  .map((e) => const FileMultipartFileConvertor()
                      .fromJson(e as MultipartFile))
                  .toList()),
          $type: $checkedConvert('service_type_id', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'brandId': 'brand_id',
        'modelId': 'model_id',
        'images': 'images[]',
        r'$type': 'service_type_id'
      },
    );

Map<String, dynamic> _$$CarForRentalPostAddRequestImplToJson(
        _$CarForRentalPostAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'year': instance.year,
      'color': instance.color,
      'price': instance.price,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
      'service_type_id': instance.$type,
    };

_$CarRoadAssistantPostAddRequestImpl
    _$$CarRoadAssistantPostAddRequestImplFromJson(Map<String, dynamic> json) =>
        $checkedCreate(
          r'_$CarRoadAssistantPostAddRequestImpl',
          json,
          ($checkedConvert) {
            final val = _$CarRoadAssistantPostAddRequestImpl(
              type: $checkedConvert('type', (v) => v as String? ?? "supply"),
              phoneNumber: $checkedConvert('phone_number', (v) => v as String),
              address: $checkedConvert('address', (v) => v as String?),
              content: $checkedConvert('content', (v) => v as String),
              per: $checkedConvert(
                  'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
              images: $checkedConvert(
                  'images[]',
                  (v) => (v as List<dynamic>)
                      .map((e) => const FileMultipartFileConvertor()
                          .fromJson(e as MultipartFile))
                      .toList()),
              $type: $checkedConvert('service_type_id', (v) => v as String?),
            );
            return val;
          },
          fieldKeyMap: const {
            'phoneNumber': 'phone_number',
            'images': 'images[]',
            r'$type': 'service_type_id'
          },
        );

Map<String, dynamic> _$$CarRoadAssistantPostAddRequestImplToJson(
        _$CarRoadAssistantPostAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
      'service_type_id': instance.$type,
    };

_$CarSparePartsPostAddRequestImpl _$$CarSparePartsPostAddRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CarSparePartsPostAddRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$CarSparePartsPostAddRequestImpl(
          type: $checkedConvert('type', (v) => v as String? ?? "supply"),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          price: $checkedConvert('price', (v) => (v as num).toInt()),
          brandId: $checkedConvert('brand_id', (v) => (v as num).toInt()),
          modelId: $checkedConvert('model_id', (v) => (v as num).toInt()),
          fromYear: $checkedConvert('from_year', (v) => (v as num).toInt()),
          toYear: $checkedConvert('to_year', (v) => (v as num).toInt()),
          status: $checkedConvert(
              'status', (v) => $enumDecode(_$SparePartsTypeEnumMap, v)),
          images: $checkedConvert(
              'images[]',
              (v) => (v as List<dynamic>)
                  .map((e) => const FileMultipartFileConvertor()
                      .fromJson(e as MultipartFile))
                  .toList()),
          $type: $checkedConvert('service_type_id', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'brandId': 'brand_id',
        'modelId': 'model_id',
        'fromYear': 'from_year',
        'toYear': 'to_year',
        'images': 'images[]',
        r'$type': 'service_type_id'
      },
    );

Map<String, dynamic> _$$CarSparePartsPostAddRequestImplToJson(
        _$CarSparePartsPostAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'price': instance.price,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'from_year': instance.fromYear,
      'to_year': instance.toYear,
      'status': _$SparePartsTypeEnumMap[instance.status]!,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
      'service_type_id': instance.$type,
    };

const _$SparePartsTypeEnumMap = {
  SparePartsType.newPart: 'new',
  SparePartsType.oldPart: 'old',
};

_$CarWorkshopsPostAddRequestImpl _$$CarWorkshopsPostAddRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CarWorkshopsPostAddRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$CarWorkshopsPostAddRequestImpl(
          type: $checkedConvert('type', (v) => v as String? ?? "supply"),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
          content: $checkedConvert('content', (v) => v as String),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          images: $checkedConvert(
              'images[]',
              (v) => (v as List<dynamic>)
                  .map((e) => const FileMultipartFileConvertor()
                      .fromJson(e as MultipartFile))
                  .toList()),
          $type: $checkedConvert('service_type_id', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'images': 'images[]',
        r'$type': 'service_type_id'
      },
    );

Map<String, dynamic> _$$CarWorkshopsPostAddRequestImplToJson(
        _$CarWorkshopsPostAddRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'content': instance.content,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'images[]': instance.images
          .map(const FileMultipartFileConvertor().toJson)
          .toList(),
      'service_type_id': instance.$type,
    };
