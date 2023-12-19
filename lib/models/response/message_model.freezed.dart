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
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) {
  return _MessageModel.fromJson(json);
}

/// @nodoc
mixin _$MessageModel {
  int get id => throw _privateConstructorUsedError;
  int get userFromId => throw _privateConstructorUsedError;
  int get userToId => throw _privateConstructorUsedError;
  int get roomId => throw _privateConstructorUsedError;
  MessageType get contentType => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get mediaPath => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  MessageUserModel get from => throw _privateConstructorUsedError;
  MessageUserModel get to => throw _privateConstructorUsedError;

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
      int userFromId,
      int userToId,
      int roomId,
      MessageType contentType,
      String message,
      String? mediaPath,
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
    Object? userFromId = null,
    Object? userToId = null,
    Object? roomId = null,
    Object? contentType = null,
    Object? message = null,
    Object? mediaPath = freezed,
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
      userFromId: null == userFromId
          ? _value.userFromId
          : userFromId // ignore: cast_nullable_to_non_nullable
              as int,
      userToId: null == userToId
          ? _value.userToId
          : userToId // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as MessageType,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      mediaPath: freezed == mediaPath
          ? _value.mediaPath
          : mediaPath // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$MessageModelImplCopyWith<$Res>
    implements $MessageModelCopyWith<$Res> {
  factory _$$MessageModelImplCopyWith(
          _$MessageModelImpl value, $Res Function(_$MessageModelImpl) then) =
      __$$MessageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int userFromId,
      int userToId,
      int roomId,
      MessageType contentType,
      String message,
      String? mediaPath,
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
class __$$MessageModelImplCopyWithImpl<$Res>
    extends _$MessageModelCopyWithImpl<$Res, _$MessageModelImpl>
    implements _$$MessageModelImplCopyWith<$Res> {
  __$$MessageModelImplCopyWithImpl(
      _$MessageModelImpl _value, $Res Function(_$MessageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userFromId = null,
    Object? userToId = null,
    Object? roomId = null,
    Object? contentType = null,
    Object? message = null,
    Object? mediaPath = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? from = null,
    Object? to = null,
  }) {
    return _then(_$MessageModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userFromId: null == userFromId
          ? _value.userFromId
          : userFromId // ignore: cast_nullable_to_non_nullable
              as int,
      userToId: null == userToId
          ? _value.userToId
          : userToId // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as MessageType,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      mediaPath: freezed == mediaPath
          ? _value.mediaPath
          : mediaPath // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$MessageModelImpl extends _MessageModel {
  const _$MessageModelImpl(
      {required this.id,
      required this.userFromId,
      required this.userToId,
      required this.roomId,
      required this.contentType,
      required this.message,
      required this.mediaPath,
      required this.createdAt,
      required this.updatedAt,
      required this.from,
      required this.to})
      : super._();

  factory _$MessageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageModelImplFromJson(json);

  @override
  final int id;
  @override
  final int userFromId;
  @override
  final int userToId;
  @override
  final int roomId;
  @override
  final MessageType contentType;
  @override
  final String message;
  @override
  final String? mediaPath;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final MessageUserModel from;
  @override
  final MessageUserModel to;

  @override
  String toString() {
    return 'MessageModel(id: $id, userFromId: $userFromId, userToId: $userToId, roomId: $roomId, contentType: $contentType, message: $message, mediaPath: $mediaPath, createdAt: $createdAt, updatedAt: $updatedAt, from: $from, to: $to)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userFromId, userFromId) ||
                other.userFromId == userFromId) &&
            (identical(other.userToId, userToId) ||
                other.userToId == userToId) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.mediaPath, mediaPath) ||
                other.mediaPath == mediaPath) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, userFromId, userToId, roomId,
      contentType, message, mediaPath, createdAt, updatedAt, from, to);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageModelImplCopyWith<_$MessageModelImpl> get copyWith =>
      __$$MessageModelImplCopyWithImpl<_$MessageModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageModelImplToJson(
      this,
    );
  }
}

abstract class _MessageModel extends MessageModel {
  const factory _MessageModel(
      {required final int id,
      required final int userFromId,
      required final int userToId,
      required final int roomId,
      required final MessageType contentType,
      required final String message,
      required final String? mediaPath,
      required final DateTime createdAt,
      required final DateTime updatedAt,
      required final MessageUserModel from,
      required final MessageUserModel to}) = _$MessageModelImpl;
  const _MessageModel._() : super._();

  factory _MessageModel.fromJson(Map<String, dynamic> json) =
      _$MessageModelImpl.fromJson;

  @override
  int get id;
  @override
  int get userFromId;
  @override
  int get userToId;
  @override
  int get roomId;
  @override
  MessageType get contentType;
  @override
  String get message;
  @override
  String? get mediaPath;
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
  _$$MessageModelImplCopyWith<_$MessageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
class _$MessageUserModelImpl implements _MessageUserModel {
  _$MessageUserModelImpl({required this.id, required this.name});

  factory _$MessageUserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageUserModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'MessageUserModel(id: $id, name: $name)';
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
