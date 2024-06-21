// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) {
  switch (json['content_type']) {
    case 'text':
      return MessageTextModel.fromJson(json);
    case 'image':
      return MessageImageModel.fromJson(json);

    default:
      return MessageFallbackModel.fromJson(json);
  }
}

/// @nodoc
mixin _$MessageModel {
  int get id => throw _privateConstructorUsedError;
  int get roomId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  MessageUserModel get from => throw _privateConstructorUsedError;
  MessageUserModel get to => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)
        text,
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)
        image,
    required TResult Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)
        fallback,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)?
        text,
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)?
        image,
    TResult? Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)?
        fallback,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String message)?
        text,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String mediaPath)?
        image,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to)?
        fallback,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MessageTextModel value) text,
    required TResult Function(MessageImageModel value) image,
    required TResult Function(MessageFallbackModel value) fallback,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MessageTextModel value)? text,
    TResult? Function(MessageImageModel value)? image,
    TResult? Function(MessageFallbackModel value)? fallback,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MessageTextModel value)? text,
    TResult Function(MessageImageModel value)? image,
    TResult Function(MessageFallbackModel value)? fallback,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageModelCopyWith<MessageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageModelCopyWith<$Res> {
  factory $MessageModelCopyWith(
          MessageModel value, $Res Function(MessageModel) then) =
      _$MessageModelCopyWithImpl<$Res, MessageModel>;
  @useResult
  $Res call(
      {int id,
      int roomId,
      DateTime createdAt,
      DateTime updatedAt,
      MessageUserModel from,
      MessageUserModel to});

  $MessageUserModelCopyWith<$Res> get from;
  $MessageUserModelCopyWith<$Res> get to;
}

/// @nodoc
class _$MessageModelCopyWithImpl<$Res, $Val extends MessageModel>
    implements $MessageModelCopyWith<$Res> {
  _$MessageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? roomId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? from = null,
    Object? to = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MessageUserModelCopyWith<$Res> get from {
    return $MessageUserModelCopyWith<$Res>(_value.from, (value) {
      return _then(_value.copyWith(from: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $MessageUserModelCopyWith<$Res> get to {
    return $MessageUserModelCopyWith<$Res>(_value.to, (value) {
      return _then(_value.copyWith(to: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MessageTextModelImplCopyWith<$Res>
    implements $MessageModelCopyWith<$Res> {
  factory _$$MessageTextModelImplCopyWith(_$MessageTextModelImpl value,
          $Res Function(_$MessageTextModelImpl) then) =
      __$$MessageTextModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int roomId,
      DateTime createdAt,
      DateTime updatedAt,
      MessageUserModel from,
      MessageUserModel to,
      String message});

  @override
  $MessageUserModelCopyWith<$Res> get from;
  @override
  $MessageUserModelCopyWith<$Res> get to;
}

/// @nodoc
class __$$MessageTextModelImplCopyWithImpl<$Res>
    extends _$MessageModelCopyWithImpl<$Res, _$MessageTextModelImpl>
    implements _$$MessageTextModelImplCopyWith<$Res> {
  __$$MessageTextModelImplCopyWithImpl(_$MessageTextModelImpl _value,
      $Res Function(_$MessageTextModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? roomId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? from = null,
    Object? to = null,
    Object? message = null,
  }) {
    return _then(_$MessageTextModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$MessageTextModelImpl extends MessageTextModel
    with DiagnosticableTreeMixin {
  const _$MessageTextModelImpl(
      {required this.id,
      required this.roomId,
      required this.createdAt,
      required this.updatedAt,
      required this.from,
      required this.to,
      required this.message,
      final String? $type})
      : $type = $type ?? 'text',
        super._();

  factory _$MessageTextModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageTextModelImplFromJson(json);

  @override
  final int id;
  @override
  final int roomId;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final MessageUserModel from;
  @override
  final MessageUserModel to;
  @override
  final String message;

  @JsonKey(name: 'content_type')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MessageModel.text(id: $id, roomId: $roomId, createdAt: $createdAt, updatedAt: $updatedAt, from: $from, to: $to, message: $message)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MessageModel.text'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('roomId', roomId))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('from', from))
      ..add(DiagnosticsProperty('to', to))
      ..add(DiagnosticsProperty('message', message));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageTextModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, roomId, createdAt, updatedAt, from, to, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageTextModelImplCopyWith<_$MessageTextModelImpl> get copyWith =>
      __$$MessageTextModelImplCopyWithImpl<_$MessageTextModelImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)
        text,
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)
        image,
    required TResult Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)
        fallback,
  }) {
    return text(id, roomId, createdAt, updatedAt, from, to, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)?
        text,
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)?
        image,
    TResult? Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)?
        fallback,
  }) {
    return text?.call(id, roomId, createdAt, updatedAt, from, to, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String message)?
        text,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String mediaPath)?
        image,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to)?
        fallback,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(id, roomId, createdAt, updatedAt, from, to, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MessageTextModel value) text,
    required TResult Function(MessageImageModel value) image,
    required TResult Function(MessageFallbackModel value) fallback,
  }) {
    return text(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MessageTextModel value)? text,
    TResult? Function(MessageImageModel value)? image,
    TResult? Function(MessageFallbackModel value)? fallback,
  }) {
    return text?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MessageTextModel value)? text,
    TResult Function(MessageImageModel value)? image,
    TResult Function(MessageFallbackModel value)? fallback,
    required TResult orElse(),
  }) {
    if (text != null) {
      return text(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageTextModelImplToJson(
      this,
    );
  }
}

abstract class MessageTextModel extends MessageModel {
  const factory MessageTextModel(
      {required final int id,
      required final int roomId,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      required final MessageUserModel from,
      required final MessageUserModel to,
      required final String message}) = _$MessageTextModelImpl;
  const MessageTextModel._() : super._();

  factory MessageTextModel.fromJson(Map<String, dynamic> json) =
      _$MessageTextModelImpl.fromJson;

  @override
  int get id;
  @override
  int get roomId;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  MessageUserModel get from;
  @override
  MessageUserModel get to;
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$MessageTextModelImplCopyWith<_$MessageTextModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MessageImageModelImplCopyWith<$Res>
    implements $MessageModelCopyWith<$Res> {
  factory _$$MessageImageModelImplCopyWith(_$MessageImageModelImpl value,
          $Res Function(_$MessageImageModelImpl) then) =
      __$$MessageImageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int roomId,
      DateTime createdAt,
      DateTime updatedAt,
      MessageUserModel from,
      MessageUserModel to,
      String mediaPath});

  @override
  $MessageUserModelCopyWith<$Res> get from;
  @override
  $MessageUserModelCopyWith<$Res> get to;
}

/// @nodoc
class __$$MessageImageModelImplCopyWithImpl<$Res>
    extends _$MessageModelCopyWithImpl<$Res, _$MessageImageModelImpl>
    implements _$$MessageImageModelImplCopyWith<$Res> {
  __$$MessageImageModelImplCopyWithImpl(_$MessageImageModelImpl _value,
      $Res Function(_$MessageImageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? roomId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? from = null,
    Object? to = null,
    Object? mediaPath = null,
  }) {
    return _then(_$MessageImageModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
      mediaPath: null == mediaPath
          ? _value.mediaPath
          : mediaPath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$MessageImageModelImpl extends MessageImageModel
    with DiagnosticableTreeMixin {
  const _$MessageImageModelImpl(
      {required this.id,
      required this.roomId,
      required this.createdAt,
      required this.updatedAt,
      required this.from,
      required this.to,
      required this.mediaPath,
      final String? $type})
      : $type = $type ?? 'image',
        super._();

  factory _$MessageImageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageImageModelImplFromJson(json);

  @override
  final int id;
  @override
  final int roomId;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final MessageUserModel from;
  @override
  final MessageUserModel to;
  @override
  final String mediaPath;

  @JsonKey(name: 'content_type')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MessageModel.image(id: $id, roomId: $roomId, createdAt: $createdAt, updatedAt: $updatedAt, from: $from, to: $to, mediaPath: $mediaPath)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MessageModel.image'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('roomId', roomId))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('from', from))
      ..add(DiagnosticsProperty('to', to))
      ..add(DiagnosticsProperty('mediaPath', mediaPath));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageImageModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.mediaPath, mediaPath) ||
                other.mediaPath == mediaPath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, roomId, createdAt, updatedAt, from, to, mediaPath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageImageModelImplCopyWith<_$MessageImageModelImpl> get copyWith =>
      __$$MessageImageModelImplCopyWithImpl<_$MessageImageModelImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)
        text,
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)
        image,
    required TResult Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)
        fallback,
  }) {
    return image(id, roomId, createdAt, updatedAt, from, to, mediaPath);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)?
        text,
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)?
        image,
    TResult? Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)?
        fallback,
  }) {
    return image?.call(id, roomId, createdAt, updatedAt, from, to, mediaPath);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String message)?
        text,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String mediaPath)?
        image,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to)?
        fallback,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(id, roomId, createdAt, updatedAt, from, to, mediaPath);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MessageTextModel value) text,
    required TResult Function(MessageImageModel value) image,
    required TResult Function(MessageFallbackModel value) fallback,
  }) {
    return image(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MessageTextModel value)? text,
    TResult? Function(MessageImageModel value)? image,
    TResult? Function(MessageFallbackModel value)? fallback,
  }) {
    return image?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MessageTextModel value)? text,
    TResult Function(MessageImageModel value)? image,
    TResult Function(MessageFallbackModel value)? fallback,
    required TResult orElse(),
  }) {
    if (image != null) {
      return image(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageImageModelImplToJson(
      this,
    );
  }
}

abstract class MessageImageModel extends MessageModel {
  const factory MessageImageModel(
      {required final int id,
      required final int roomId,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      required final MessageUserModel from,
      required final MessageUserModel to,
      required final String mediaPath}) = _$MessageImageModelImpl;
  const MessageImageModel._() : super._();

  factory MessageImageModel.fromJson(Map<String, dynamic> json) =
      _$MessageImageModelImpl.fromJson;

  @override
  int get id;
  @override
  int get roomId;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  MessageUserModel get from;
  @override
  MessageUserModel get to;
  String get mediaPath;
  @override
  @JsonKey(ignore: true)
  _$$MessageImageModelImplCopyWith<_$MessageImageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MessageFallbackModelImplCopyWith<$Res>
    implements $MessageModelCopyWith<$Res> {
  factory _$$MessageFallbackModelImplCopyWith(_$MessageFallbackModelImpl value,
          $Res Function(_$MessageFallbackModelImpl) then) =
      __$$MessageFallbackModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int roomId,
      DateTime createdAt,
      DateTime updatedAt,
      MessageUserModel from,
      MessageUserModel to});

  @override
  $MessageUserModelCopyWith<$Res> get from;
  @override
  $MessageUserModelCopyWith<$Res> get to;
}

/// @nodoc
class __$$MessageFallbackModelImplCopyWithImpl<$Res>
    extends _$MessageModelCopyWithImpl<$Res, _$MessageFallbackModelImpl>
    implements _$$MessageFallbackModelImplCopyWith<$Res> {
  __$$MessageFallbackModelImplCopyWithImpl(_$MessageFallbackModelImpl _value,
      $Res Function(_$MessageFallbackModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? roomId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? from = null,
    Object? to = null,
  }) {
    return _then(_$MessageFallbackModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as MessageUserModel,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$MessageFallbackModelImpl extends MessageFallbackModel
    with DiagnosticableTreeMixin {
  const _$MessageFallbackModelImpl(
      {required this.id,
      required this.roomId,
      required this.createdAt,
      required this.updatedAt,
      required this.from,
      required this.to,
      final String? $type})
      : $type = $type ?? 'fallback',
        super._();

  factory _$MessageFallbackModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageFallbackModelImplFromJson(json);

  @override
  final int id;
  @override
  final int roomId;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final MessageUserModel from;
  @override
  final MessageUserModel to;

  @JsonKey(name: 'content_type')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MessageModel.fallback(id: $id, roomId: $roomId, createdAt: $createdAt, updatedAt: $updatedAt, from: $from, to: $to)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MessageModel.fallback'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('roomId', roomId))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('from', from))
      ..add(DiagnosticsProperty('to', to));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageFallbackModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, roomId, createdAt, updatedAt, from, to);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageFallbackModelImplCopyWith<_$MessageFallbackModelImpl>
      get copyWith =>
          __$$MessageFallbackModelImplCopyWithImpl<_$MessageFallbackModelImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)
        text,
    required TResult Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)
        image,
    required TResult Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)
        fallback,
  }) {
    return fallback(id, roomId, createdAt, updatedAt, from, to);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String message)?
        text,
    TResult? Function(
            int id,
            int roomId,
            DateTime createdAt,
            DateTime updatedAt,
            MessageUserModel from,
            MessageUserModel to,
            String mediaPath)?
        image,
    TResult? Function(int id, int roomId, DateTime createdAt,
            DateTime updatedAt, MessageUserModel from, MessageUserModel to)?
        fallback,
  }) {
    return fallback?.call(id, roomId, createdAt, updatedAt, from, to);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String message)?
        text,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to, String mediaPath)?
        image,
    TResult Function(int id, int roomId, DateTime createdAt, DateTime updatedAt,
            MessageUserModel from, MessageUserModel to)?
        fallback,
    required TResult orElse(),
  }) {
    if (fallback != null) {
      return fallback(id, roomId, createdAt, updatedAt, from, to);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(MessageTextModel value) text,
    required TResult Function(MessageImageModel value) image,
    required TResult Function(MessageFallbackModel value) fallback,
  }) {
    return fallback(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(MessageTextModel value)? text,
    TResult? Function(MessageImageModel value)? image,
    TResult? Function(MessageFallbackModel value)? fallback,
  }) {
    return fallback?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(MessageTextModel value)? text,
    TResult Function(MessageImageModel value)? image,
    TResult Function(MessageFallbackModel value)? fallback,
    required TResult orElse(),
  }) {
    if (fallback != null) {
      return fallback(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageFallbackModelImplToJson(
      this,
    );
  }
}

abstract class MessageFallbackModel extends MessageModel {
  const factory MessageFallbackModel(
      {required final int id,
      required final int roomId,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      required final MessageUserModel from,
      required final MessageUserModel to}) = _$MessageFallbackModelImpl;
  const MessageFallbackModel._() : super._();

  factory MessageFallbackModel.fromJson(Map<String, dynamic> json) =
      _$MessageFallbackModelImpl.fromJson;

  @override
  int get id;
  @override
  int get roomId;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  MessageUserModel get from;
  @override
  MessageUserModel get to;
  @override
  @JsonKey(ignore: true)
  _$$MessageFallbackModelImplCopyWith<_$MessageFallbackModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

MessageUserModel _$MessageUserModelFromJson(Map<String, dynamic> json) {
  return _MessageUserModel.fromJson(json);
}

/// @nodoc
mixin _$MessageUserModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageUserModelCopyWith<MessageUserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageUserModelCopyWith<$Res> {
  factory $MessageUserModelCopyWith(
          MessageUserModel value, $Res Function(MessageUserModel) then) =
      _$MessageUserModelCopyWithImpl<$Res, MessageUserModel>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$MessageUserModelCopyWithImpl<$Res, $Val extends MessageUserModel>
    implements $MessageUserModelCopyWith<$Res> {
  _$MessageUserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageUserModelImplCopyWith<$Res>
    implements $MessageUserModelCopyWith<$Res> {
  factory _$$MessageUserModelImplCopyWith(_$MessageUserModelImpl value,
          $Res Function(_$MessageUserModelImpl) then) =
      __$$MessageUserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$MessageUserModelImplCopyWithImpl<$Res>
    extends _$MessageUserModelCopyWithImpl<$Res, _$MessageUserModelImpl>
    implements _$$MessageUserModelImplCopyWith<$Res> {
  __$$MessageUserModelImplCopyWithImpl(_$MessageUserModelImpl _value,
      $Res Function(_$MessageUserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$MessageUserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageUserModelImpl
    with DiagnosticableTreeMixin
    implements _MessageUserModel {
  _$MessageUserModelImpl({required this.id, required this.name});

  factory _$MessageUserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageUserModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MessageUserModel(id: $id, name: $name)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MessageUserModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageUserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageUserModelImplCopyWith<_$MessageUserModelImpl> get copyWith =>
      __$$MessageUserModelImplCopyWithImpl<_$MessageUserModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageUserModelImplToJson(
      this,
    );
  }
}

abstract class _MessageUserModel implements MessageUserModel {
  factory _MessageUserModel(
      {required final int id,
      required final String name}) = _$MessageUserModelImpl;

  factory _MessageUserModel.fromJson(Map<String, dynamic> json) =
      _$MessageUserModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$MessageUserModelImplCopyWith<_$MessageUserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
