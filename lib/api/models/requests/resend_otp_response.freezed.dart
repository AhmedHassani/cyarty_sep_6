// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resend_otp_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ResendOtpResponse _$ResendOtpResponseFromJson(Map<String, dynamic> json) {
  return _ResendOtpResponse.fromJson(json);
}

/// @nodoc
mixin _$ResendOtpResponse {
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResendOtpResponseCopyWith<$Res> {
  factory $ResendOtpResponseCopyWith(
          ResendOtpResponse value, $Res Function(ResendOtpResponse) then) =
      _$ResendOtpResponseCopyWithImpl<$Res, ResendOtpResponse>;
}

/// @nodoc
class _$ResendOtpResponseCopyWithImpl<$Res, $Val extends ResendOtpResponse>
    implements $ResendOtpResponseCopyWith<$Res> {
  _$ResendOtpResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ResendOtpResponseImplCopyWith<$Res> {
  factory _$$ResendOtpResponseImplCopyWith(_$ResendOtpResponseImpl value,
          $Res Function(_$ResendOtpResponseImpl) then) =
      __$$ResendOtpResponseImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResendOtpResponseImplCopyWithImpl<$Res>
    extends _$ResendOtpResponseCopyWithImpl<$Res, _$ResendOtpResponseImpl>
    implements _$$ResendOtpResponseImplCopyWith<$Res> {
  __$$ResendOtpResponseImplCopyWithImpl(_$ResendOtpResponseImpl _value,
      $Res Function(_$ResendOtpResponseImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@jsonSerializable
class _$ResendOtpResponseImpl
    with DiagnosticableTreeMixin
    implements _ResendOtpResponse {
  _$ResendOtpResponseImpl();

  factory _$ResendOtpResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ResendOtpResponseImplFromJson(json);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ResendOtpResponse()';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty('type', 'ResendOtpResponse'));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResendOtpResponseImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  Map<String, dynamic> toJson() {
    return _$$ResendOtpResponseImplToJson(
      this,
    );
  }
}

abstract class _ResendOtpResponse implements ResendOtpResponse {
  factory _ResendOtpResponse() = _$ResendOtpResponseImpl;

  factory _ResendOtpResponse.fromJson(Map<String, dynamic> json) =
      _$ResendOtpResponseImpl.fromJson;
}
