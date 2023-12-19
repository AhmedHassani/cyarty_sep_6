// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VerifyRequestImpl _$$VerifyRequestImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$VerifyRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$VerifyRequestImpl(
          phone: $checkedConvert('phone', (v) => v as String),
          otp: $checkedConvert('otp', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$VerifyRequestImplToJson(_$VerifyRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'otp': instance.otp,
    };
