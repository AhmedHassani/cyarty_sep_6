// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceTypeModelImpl _$$ServiceTypeModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ServiceTypeModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ServiceTypeModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$ServiceTypeModelImplToJson(
        _$ServiceTypeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
