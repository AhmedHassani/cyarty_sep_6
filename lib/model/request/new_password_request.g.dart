// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_password_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ResetPasswordRequestImpl _$$ResetPasswordRequestImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$ResetPasswordRequestImpl',
      json,
      ($checkedConvert) {
        final val = _$ResetPasswordRequestImpl(
          newPassword: $checkedConvert('new_password', (v) => v as String),
          phone: $checkedConvert('phone', (v) => v as String),
          otp: $checkedConvert('otp', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {'newPassword': 'new_password'},
    );

Map<String, dynamic> _$$ResetPasswordRequestImplToJson(
        _$ResetPasswordRequestImpl instance) =>
    <String, dynamic>{
      'new_password': instance.newPassword,
      'phone': instance.phone,
      'otp': instance.otp,
    };
