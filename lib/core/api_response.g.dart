// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiErrorResponseImpl _$$ApiErrorResponseImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ApiErrorResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$ApiErrorResponseImpl(
          success: $checkedConvert('success', (v) => v as bool),
          userMessage: $checkedConvert('user_message', (v) => v as String),
          messages: $checkedConvert(
              'message', (v) => const ApiErrorResponseConverter().fromJson(v)),
        );
        return val;
      },
      fieldKeyMap: const {'userMessage': 'user_message', 'messages': 'message'},
    );

Map<String, dynamic> _$$ApiErrorResponseImplToJson(
        _$ApiErrorResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'user_message': instance.userMessage,
      'message': const ApiErrorResponseConverter().toJson(instance.messages),
    };

_$ApiDataResponseImpl<T> _$$ApiDataResponseImplFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    $checkedCreate(
      r'_$ApiDataResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$ApiDataResponseImpl<T>(
          success: $checkedConvert('success', (v) => v as bool),
          data: $checkedConvert(
              'data', (v) => _$nullableGenericFromJson(v, fromJsonT)),
          message: $checkedConvert('message', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$ApiDataResponseImplToJson<T>(
  _$ApiDataResponseImpl<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'success': instance.success,
      'data': _$nullableGenericToJson(instance.data, toJsonT),
      'message': instance.message,
    };

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);
