// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_down_controller.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CountDownValueValueInProgressImpl
    _$$CountDownValueValueInProgressImplFromJson(Map<String, dynamic> json) =>
        _$CountDownValueValueInProgressImpl(
          Duration(microseconds: (json['duration'] as num).toInt()),
          $type: json['runtimeType'] as String?,
        );

Map<String, dynamic> _$$CountDownValueValueInProgressImplToJson(
        _$CountDownValueValueInProgressImpl instance) =>
    <String, dynamic>{
      'duration': instance.duration.inMicroseconds,
      'runtimeType': instance.$type,
    };

_$CountDownValueValueFinishedImpl _$$CountDownValueValueFinishedImplFromJson(
        Map<String, dynamic> json) =>
    _$CountDownValueValueFinishedImpl(
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$CountDownValueValueFinishedImplToJson(
        _$CountDownValueValueFinishedImpl instance) =>
    <String, dynamic>{
      'runtimeType': instance.$type,
    };
