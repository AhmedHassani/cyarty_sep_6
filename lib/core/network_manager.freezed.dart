// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_manager.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

ApiExceptionResponse _$ApiExceptionResponseFromJson(Map<String, dynamic> json) {
  return _ApiExceptionResponse.fromJson(json);
}

/// @nodoc
mixin _$ApiExceptionResponse {
  bool get success => throw _privateConstructorUsedError;
  String get userMessage => throw _privateConstructorUsedError;
  @ApiExceptionMessageConverter()
  Map<String, List<String>> get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApiExceptionResponseCopyWith<ApiExceptionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiExceptionResponseCopyWith<$Res> {
  factory $ApiExceptionResponseCopyWith(ApiExceptionResponse value,
          $Res Function(ApiExceptionResponse) then) =
      _$ApiExceptionResponseCopyWithImpl<$Res, ApiExceptionResponse>;
  @useResult
  $Res call(
      {bool success,
      String userMessage,
      @ApiExceptionMessageConverter() Map<String, List<String>> message});
}

/// @nodoc
class _$ApiExceptionResponseCopyWithImpl<$Res,
        $Val extends ApiExceptionResponse>
    implements $ApiExceptionResponseCopyWith<$Res> {
  _$ApiExceptionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? userMessage = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      userMessage: null == userMessage
          ? _value.userMessage
          : userMessage // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApiExceptionResponseImplCopyWith<$Res>
    implements $ApiExceptionResponseCopyWith<$Res> {
  factory _$$ApiExceptionResponseImplCopyWith(_$ApiExceptionResponseImpl value,
          $Res Function(_$ApiExceptionResponseImpl) then) =
      __$$ApiExceptionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      String userMessage,
      @ApiExceptionMessageConverter() Map<String, List<String>> message});
}

/// @nodoc
class __$$ApiExceptionResponseImplCopyWithImpl<$Res>
    extends _$ApiExceptionResponseCopyWithImpl<$Res, _$ApiExceptionResponseImpl>
    implements _$$ApiExceptionResponseImplCopyWith<$Res> {
  __$$ApiExceptionResponseImplCopyWithImpl(_$ApiExceptionResponseImpl _value,
      $Res Function(_$ApiExceptionResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? userMessage = null,
    Object? message = null,
  }) {
    return _then(_$ApiExceptionResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      userMessage: null == userMessage
          ? _value.userMessage
          : userMessage // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value._message
          : message // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ApiExceptionResponseImpl implements _ApiExceptionResponse {
  _$ApiExceptionResponseImpl(
      {required this.success,
      required this.userMessage,
      @ApiExceptionMessageConverter()
      required final Map<String, List<String>> message})
      : _message = message;

  factory _$ApiExceptionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiExceptionResponseImplFromJson(json);

  @override
  final bool success;
  @override
  final String userMessage;
  final Map<String, List<String>> _message;
  @override
  @ApiExceptionMessageConverter()
  Map<String, List<String>> get message {
    if (_message is EqualUnmodifiableMapView) return _message;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_message);
  }

  @override
  String toString() {
    return 'ApiExceptionResponse(success: $success, userMessage: $userMessage, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiExceptionResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.userMessage, userMessage) ||
                other.userMessage == userMessage) &&
            const DeepCollectionEquality().equals(other._message, _message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, userMessage,
      const DeepCollectionEquality().hash(_message));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiExceptionResponseImplCopyWith<_$ApiExceptionResponseImpl>
      get copyWith =>
          __$$ApiExceptionResponseImplCopyWithImpl<_$ApiExceptionResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiExceptionResponseImplToJson(
      this,
    );
  }
}

abstract class _ApiExceptionResponse implements ApiExceptionResponse {
  factory _ApiExceptionResponse(
          {required final bool success,
          required final String userMessage,
          @ApiExceptionMessageConverter()
          required final Map<String, List<String>> message}) =
      _$ApiExceptionResponseImpl;

  factory _ApiExceptionResponse.fromJson(Map<String, dynamic> json) =
      _$ApiExceptionResponseImpl.fromJson;

  @override
  bool get success;
  @override
  String get userMessage;
  @override
  @ApiExceptionMessageConverter()
  Map<String, List<String>> get message;
  @override
  @JsonKey(ignore: true)
  _$$ApiExceptionResponseImplCopyWith<_$ApiExceptionResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
