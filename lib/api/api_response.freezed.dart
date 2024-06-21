// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApiErrorResponse _$ApiErrorResponseFromJson(Map<String, dynamic> json) {
  return _ApiErrorResponse.fromJson(json);
}

/// @nodoc
mixin _$ApiErrorResponse {
  bool get success => throw _privateConstructorUsedError;
  String get userMessage => throw _privateConstructorUsedError;
  @JsonKey(name: "message")
  @ApiErrorResponseConverter()
  Map<String, List<String>> get messages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApiErrorResponseCopyWith<ApiErrorResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiErrorResponseCopyWith<$Res> {
  factory $ApiErrorResponseCopyWith(
          ApiErrorResponse value, $Res Function(ApiErrorResponse) then) =
      _$ApiErrorResponseCopyWithImpl<$Res, ApiErrorResponse>;
  @useResult
  $Res call(
      {bool success,
      String userMessage,
      @JsonKey(name: "message")
      @ApiErrorResponseConverter()
      Map<String, List<String>> messages});
}

/// @nodoc
class _$ApiErrorResponseCopyWithImpl<$Res, $Val extends ApiErrorResponse>
    implements $ApiErrorResponseCopyWith<$Res> {
  _$ApiErrorResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? userMessage = null,
    Object? messages = null,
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
      messages: null == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApiErrorResponseImplCopyWith<$Res>
    implements $ApiErrorResponseCopyWith<$Res> {
  factory _$$ApiErrorResponseImplCopyWith(_$ApiErrorResponseImpl value,
          $Res Function(_$ApiErrorResponseImpl) then) =
      __$$ApiErrorResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      String userMessage,
      @JsonKey(name: "message")
      @ApiErrorResponseConverter()
      Map<String, List<String>> messages});
}

/// @nodoc
class __$$ApiErrorResponseImplCopyWithImpl<$Res>
    extends _$ApiErrorResponseCopyWithImpl<$Res, _$ApiErrorResponseImpl>
    implements _$$ApiErrorResponseImplCopyWith<$Res> {
  __$$ApiErrorResponseImplCopyWithImpl(_$ApiErrorResponseImpl _value,
      $Res Function(_$ApiErrorResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? userMessage = null,
    Object? messages = null,
  }) {
    return _then(_$ApiErrorResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      userMessage: null == userMessage
          ? _value.userMessage
          : userMessage // ignore: cast_nullable_to_non_nullable
              as String,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ApiErrorResponseImpl implements _ApiErrorResponse {
  const _$ApiErrorResponseImpl(
      {required this.success,
      required this.userMessage,
      @JsonKey(name: "message")
      @ApiErrorResponseConverter()
      required final Map<String, List<String>> messages})
      : _messages = messages;

  factory _$ApiErrorResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiErrorResponseImplFromJson(json);

  @override
  final bool success;
  @override
  final String userMessage;
  final Map<String, List<String>> _messages;
  @override
  @JsonKey(name: "message")
  @ApiErrorResponseConverter()
  Map<String, List<String>> get messages {
    if (_messages is EqualUnmodifiableMapView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_messages);
  }

  @override
  String toString() {
    return 'ApiErrorResponse(success: $success, userMessage: $userMessage, messages: $messages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiErrorResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.userMessage, userMessage) ||
                other.userMessage == userMessage) &&
            const DeepCollectionEquality().equals(other._messages, _messages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, userMessage,
      const DeepCollectionEquality().hash(_messages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiErrorResponseImplCopyWith<_$ApiErrorResponseImpl> get copyWith =>
      __$$ApiErrorResponseImplCopyWithImpl<_$ApiErrorResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiErrorResponseImplToJson(
      this,
    );
  }
}

abstract class _ApiErrorResponse implements ApiErrorResponse {
  const factory _ApiErrorResponse(
          {required final bool success,
          required final String userMessage,
          @JsonKey(name: "message")
          @ApiErrorResponseConverter()
          required final Map<String, List<String>> messages}) =
      _$ApiErrorResponseImpl;

  factory _ApiErrorResponse.fromJson(Map<String, dynamic> json) =
      _$ApiErrorResponseImpl.fromJson;

  @override
  bool get success;
  @override
  String get userMessage;
  @override
  @JsonKey(name: "message")
  @ApiErrorResponseConverter()
  Map<String, List<String>> get messages;
  @override
  @JsonKey(ignore: true)
  _$$ApiErrorResponseImplCopyWith<_$ApiErrorResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApiDataResponse<T> _$ApiDataResponseFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return _ApiDataResponse<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$ApiDataResponse<T> {
  bool get success => throw _privateConstructorUsedError;
  T? get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApiDataResponseCopyWith<T, ApiDataResponse<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiDataResponseCopyWith<T, $Res> {
  factory $ApiDataResponseCopyWith(
          ApiDataResponse<T> value, $Res Function(ApiDataResponse<T>) then) =
      _$ApiDataResponseCopyWithImpl<T, $Res, ApiDataResponse<T>>;
  @useResult
  $Res call({bool success, T? data, String message});
}

/// @nodoc
class _$ApiDataResponseCopyWithImpl<T, $Res, $Val extends ApiDataResponse<T>>
    implements $ApiDataResponseCopyWith<T, $Res> {
  _$ApiDataResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? data = freezed,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApiDataResponseImplCopyWith<T, $Res>
    implements $ApiDataResponseCopyWith<T, $Res> {
  factory _$$ApiDataResponseImplCopyWith(_$ApiDataResponseImpl<T> value,
          $Res Function(_$ApiDataResponseImpl<T>) then) =
      __$$ApiDataResponseImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({bool success, T? data, String message});
}

/// @nodoc
class __$$ApiDataResponseImplCopyWithImpl<T, $Res>
    extends _$ApiDataResponseCopyWithImpl<T, $Res, _$ApiDataResponseImpl<T>>
    implements _$$ApiDataResponseImplCopyWith<T, $Res> {
  __$$ApiDataResponseImplCopyWithImpl(_$ApiDataResponseImpl<T> _value,
      $Res Function(_$ApiDataResponseImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? data = freezed,
    Object? message = null,
  }) {
    return _then(_$ApiDataResponseImpl<T>(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: true,
    createFactory: true,
    checked: true,
    explicitToJson: true,
    genericArgumentFactories: true)
class _$ApiDataResponseImpl<T> implements _ApiDataResponse<T> {
  const _$ApiDataResponseImpl(
      {required this.success, required this.data, required this.message});

  factory _$ApiDataResponseImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$ApiDataResponseImplFromJson(json, fromJsonT);

  @override
  final bool success;
  @override
  final T? data;
  @override
  final String message;

  @override
  String toString() {
    return 'ApiDataResponse<$T>(success: $success, data: $data, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiDataResponseImpl<T> &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, success, const DeepCollectionEquality().hash(data), message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiDataResponseImplCopyWith<T, _$ApiDataResponseImpl<T>> get copyWith =>
      __$$ApiDataResponseImplCopyWithImpl<T, _$ApiDataResponseImpl<T>>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$ApiDataResponseImplToJson<T>(this, toJsonT);
  }
}

abstract class _ApiDataResponse<T> implements ApiDataResponse<T> {
  const factory _ApiDataResponse(
      {required final bool success,
      required final T? data,
      required final String message}) = _$ApiDataResponseImpl<T>;

  factory _ApiDataResponse.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$ApiDataResponseImpl<T>.fromJson;

  @override
  bool get success;
  @override
  T? get data;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$ApiDataResponseImplCopyWith<T, _$ApiDataResponseImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
