// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'governorate_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GovernorateModelImpl _$$GovernorateModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$GovernorateModelImpl',
      json,
      ($checkedConvert) {
        final val = _$GovernorateModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$GovernorateModelImplToJson(
        _$GovernorateModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
