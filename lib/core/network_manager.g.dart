// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_manager.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiExceptionResponseImpl _$$ApiExceptionResponseImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ApiExceptionResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$ApiExceptionResponseImpl(
          success: $checkedConvert('success', (v) => v as bool),
          userMessage: $checkedConvert('user_message', (v) => v as String),
          message: $checkedConvert('message',
              (v) => const ApiExceptionMessageConverter().fromJson(v)),
        );
        return val;
      },
      fieldKeyMap: const {'userMessage': 'user_message'},
    );

Map<String, dynamic> _$$ApiExceptionResponseImplToJson(
        _$ApiExceptionResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'user_message': instance.userMessage,
      'message': const ApiExceptionMessageConverter().toJson(instance.message),
    };
