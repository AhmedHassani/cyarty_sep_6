// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ForgotPasswordRequestImpl _$$ForgotPasswordRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ForgotPasswordRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$ForgotPasswordRequestImpl(
          phone: $checkedConvert('phone', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$ForgotPasswordRequestImplToJson(
        _$ForgotPasswordRequestImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
    };

_$ForgotPasswordResponseImpl _$$ForgotPasswordResponseImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ForgotPasswordResponseImpl',
      json,
      ($checkedConvert) {
        final val = _$ForgotPasswordResponseImpl(
          otp: $checkedConvert('otp', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$ForgotPasswordResponseImplToJson(
        _$ForgotPasswordResponseImpl instance) =>
    <String, dynamic>{
      'otp': instance.otp,
    };
