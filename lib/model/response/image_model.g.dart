// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ImageModelImpl _$$ImageModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ImageModelImpl',
      json,
      ($checkedConvert) {
        final val = _$ImageModelImpl(
          serviceID: $checkedConvert('service_i_d', (v) => v as int),
          imagePath: $checkedConvert('image_path', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'serviceID': 'service_i_d',
        'imagePath': 'image_path'
      },
    );

Map<String, dynamic> _$$ImageModelImplToJson(_$ImageModelImpl instance) =>
    <String, dynamic>{
      'service_i_d': instance.serviceID,
      'image_path': instance.imagePath,
    };
