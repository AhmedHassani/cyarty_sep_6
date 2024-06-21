// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BrandModelImpl _$$BrandModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$BrandModelImpl',
      json,
      ($checkedConvert) {
        final val = _$BrandModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          models: $checkedConvert(
              'models',
              (v) =>
                  (v as List<dynamic>?)
                      ?.map((e) =>
                          CarModelsModel.fromJson(e as Map<String, dynamic>))
                      .toList() ??
                  const []),
        );
        return val;
      },
    );

Map<String, dynamic> _$$BrandModelImplToJson(_$BrandModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'models': instance.models.map((e) => e.toJson()).toList(),
    };

_$CarModelsModelImpl _$$CarModelsModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$CarModelsModelImpl',
      json,
      ($checkedConvert) {
        final val = _$CarModelsModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          brandId: $checkedConvert('brand_id', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {'brandId': 'brand_id'},
    );

Map<String, dynamic> _$$CarModelsModelImplToJson(
        _$CarModelsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brand_id': instance.brandId,
    };
