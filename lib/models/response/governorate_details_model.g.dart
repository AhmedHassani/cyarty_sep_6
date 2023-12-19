// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'governorate_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GovernorateDetailsModelImpl _$$GovernorateDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$GovernorateDetailsModelImpl',
      json,
      ($checkedConvert) {
        final val = _$GovernorateDetailsModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          cities: $checkedConvert(
              'cities',
              (v) => (v as List<dynamic>)
                  .map((e) => GovernorateDetailsCityModel.fromJson(
                      e as Map<String, dynamic>))
                  .toList()),
        );
        return val;
      },
    );

Map<String, dynamic> _$$GovernorateDetailsModelImplToJson(
        _$GovernorateDetailsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cities': instance.cities.map((e) => e.toJson()).toList(),
    };

_$GovernorateDetailsCityModelImpl _$$GovernorateDetailsCityModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$GovernorateDetailsCityModelImpl',
      json,
      ($checkedConvert) {
        final val = _$GovernorateDetailsCityModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          governorateId: $checkedConvert('governorate_id', (v) => v as int),
        );
        return val;
      },
      fieldKeyMap: const {'governorateId': 'governorate_id'},
    );

Map<String, dynamic> _$$GovernorateDetailsCityModelImplToJson(
        _$GovernorateDetailsCityModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'governorate_id': instance.governorateId,
    };
