// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MessageRequest _$MessageRequestFromJson(Map<String, dynamic> json) {
  switch (json['content_type']) {
    case 'text':
      return MessageTextRequest.fromJson(json);
    case 'image':
      return MessageImageRequest.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'content_type', 'MessageRequest',
          'Invalid union type "${json['content_type']}"!');
  }
}

/// @nodoc
mixin _$MessageRequest {
  int get toUserId => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int toUserId, String message) text,
    required TResult Function(int toUserId, XFile image) image,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int toUserId, String message)? text,
    TResult? Function(int toUserId, XFile image)? image,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int toUserId, String message)? text,
    TResult Function(int toUserId, XFile image)? image,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MessageTextRequest value) text,
    required TResult Function(MessageImageRequest value) image,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MessageTextRequest value)? text,
    TResult? Function(MessageImageRequest value)? image,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MessageTextRequest value)? text,
    TResult Function(MessageImageRequest value)? image,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageRequestCopyWith<MessageRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageRequestCopyWith<$Res> {
  factory $MessageRequestCopyWith(
          MessageRequest value, $Res Function(MessageRequest) then) =
      _$MessageRequestCopyWithImpl<$Res, MessageRequest>;
  @useResult
  $Res call({int toUserId});
}

/// @nodoc
class _$MessageRequestCopyWithImpl<$Res, $Val extends MessageRequest>
    implements $MessageRequestCopyWith<$Res> {
  _$MessageRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? toUserId = null,
  }) {
    return _then(_value.copyWith(
      toUserId: null == toUserId
          ? _value.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageTextRequestImplCopyWith<$Res>
    implements $MessageRequestCopyWith<$Res> {
  factory _$$MessageTextRequestImplCopyWith(_$MessageTextRequestImpl value,
          $Res Function(_$MessageTextRequestImpl) then) =
      __$$MessageTextRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int toUserId, String message});
}

/// @nodoc
class __$$MessageTextRequestImplCopyWithImpl<$Res>
    extends _$MessageRequestCopyWithImpl<$Res, _$MessageTextRequestImpl>
    implements _$$MessageTextRequestImplCopyWith<$Res> {
  __$$MessageTextRequestImplCopyWithImpl(_$MessageTextRequestImpl _value,
      $Res Function(_$MessageTextRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? toUserId = null,
    Object? message = null,
  }) {
    return _then(_$MessageTextRequestImpl(
      toUserId: null == toUserId
          ? _value.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$MessageTextRequestImpl implements MessageTextRequest {
  const _$MessageTextRequestImpl(
      {required this.toUserId, required this.message, final String? $type})
      : $type = $type ?? 'text';

  factory _$MessageTextRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageTextRequestImplFromJson(json);

  @override
  final int toUserId;
  @override
  final String message;

  @JsonKey(name: 'content_type')
  final String $type;

  @override
  String toString() {
    return 'MessageRequest.text(toUserId: $toUserId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageTextRequestImpl &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, toUserId, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageTextRequestImplCopyWith<_$MessageTextRequestImpl> get copyWith =>
      __$$MessageTextRequestImplCopyWithImpl<_$MessageTextRequestImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int toUserId, String message) text,
    required TResult Function(int toUserId, XFile image) image,
  }) {
    return text(toUserId, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int toUserId, String message)? text,
    TResult? Function(int toUserId, XFile image)? image,
  }) {
    return text?.call(toUserId, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int toUserId, String message)? text,
    TResult Function(int toUserId, XFile image)? image,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(toUserId, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MessageTextRequest value) text,
    required TResult Function(MessageImageRequest value) image,
  }) {
    return text(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MessageTextRequest value)? text,
    TResult? Function(MessageImageRequest value)? image,
  }) {
    return text?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MessageTextRequest value)? text,
    TResult Function(MessageImageRequest value)? image,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageTextRequestImplToJson(
      this,
    );
  }
}

abstract class MessageTextRequest implements MessageRequest {
  const factory MessageTextRequest(
      {required final int toUserId,
      required final String message}) = _$MessageTextRequestImpl;

  factory MessageTextRequest.fromJson(Map<String, dynamic> json) =
      _$MessageTextRequestImpl.fromJson;

  @override
  int get toUserId;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$MessageTextRequestImplCopyWith<_$MessageTextRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MessageImageRequestImplCopyWith<$Res>
    implements $MessageRequestCopyWith<$Res> {
  factory _$$MessageImageRequestImplCopyWith(_$MessageImageRequestImpl value,
          $Res Function(_$MessageImageRequestImpl) then) =
      __$$MessageImageRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int toUserId, XFile image});
}

/// @nodoc
class __$$MessageImageRequestImplCopyWithImpl<$Res>
    extends _$MessageRequestCopyWithImpl<$Res, _$MessageImageRequestImpl>
    implements _$$MessageImageRequestImplCopyWith<$Res> {
  __$$MessageImageRequestImplCopyWithImpl(_$MessageImageRequestImpl _value,
      $Res Function(_$MessageImageRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? toUserId = null,
    Object? image = null,
  }) {
    return _then(_$MessageImageRequestImpl(
      toUserId: null == toUserId
          ? _value.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as int,
      image: null == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as XFile,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$MessageImageRequestImpl implements MessageImageRequest {
  const _$MessageImageRequestImpl(
      {required this.toUserId, required this.image, final String? $type})
      : $type = $type ?? 'image';

  factory _$MessageImageRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageImageRequestImplFromJson(json);

  @override
  final int toUserId;
  @override
  final XFile image;

  @JsonKey(name: 'content_type')
  final String $type;

  @override
  String toString() {
    return 'MessageRequest.image(toUserId: $toUserId, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageImageRequestImpl &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.image, image) || other.image == image));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, toUserId, image);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageImageRequestImplCopyWith<_$MessageImageRequestImpl> get copyWith =>
      __$$MessageImageRequestImplCopyWithImpl<_$MessageImageRequestImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int toUserId, String message) text,
    required TResult Function(int toUserId, XFile image) image,
  }) {
    return image(toUserId, this.image);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int toUserId, String message)? text,
    TResult? Function(int toUserId, XFile image)? image,
  }) {
    return image?.call(toUserId, this.image);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int toUserId, String message)? text,
    TResult Function(int toUserId, XFile image)? image,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(toUserId, this.image);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MessageTextRequest value) text,
    required TResult Function(MessageImageRequest value) image,
  }) {
    return image(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MessageTextRequest value)? text,
    TResult? Function(MessageImageRequest value)? image,
  }) {
    return image?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MessageTextRequest value)? text,
    TResult Function(MessageImageRequest value)? image,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageImageRequestImplToJson(
      this,
    );
  }
}

abstract class MessageImageRequest implements MessageRequest {
  const factory MessageImageRequest(
      {required final int toUserId,
      required final XFile image}) = _$MessageImageRequestImpl;

  factory MessageImageRequest.fromJson(Map<String, dynamic> json) =
      _$MessageImageRequestImpl.fromJson;

  @override
  int get toUserId;
  XFile get image;
  @override
  @JsonKey(ignore: true)
  _$$MessageImageRequestImplCopyWith<_$MessageImageRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
