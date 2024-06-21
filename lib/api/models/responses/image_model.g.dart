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
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          serviceId: $checkedConvert('service_id', (v) => (v as num).toInt()),
          imagePath: $checkedConvert('image_path', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {'serviceId': 'service_id', 'imagePath': 'image_path'},
    );

Map<String, dynamic> _$$ImageModelImplToJson(_$ImageModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'service_id': instance.serviceId,
      'image_path': instance.imagePath,
    };
