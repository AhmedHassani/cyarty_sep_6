// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NewsModel _$NewsModelFromJson(Map<String, dynamic> json) {
  return _NewsModel.fromJson(json);
}

/// @nodoc
mixin _$NewsModel {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int get fromUserId => throw _privateConstructorUsedError;
  int get toUserId => throw _privateConstructorUsedError;
  NewsType get type => throw _privateConstructorUsedError;
  int? get postId => throw _privateConstructorUsedError;
  int? get roomId => throw _privateConstructorUsedError;
  NewsSenderModel get sender => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NewsModelCopyWith<NewsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsModelCopyWith<$Res> {
  factory $NewsModelCopyWith(NewsModel value, $Res Function(NewsModel) then) =
      _$NewsModelCopyWithImpl<$Res, NewsModel>;
  @useResult
  $Res call(
      {int id,
      String title,
      String? content,
      DateTime createdAt,
      int fromUserId,
      int toUserId,
      NewsType type,
      int? postId,
      int? roomId,
      NewsSenderModel sender});

  $NewsSenderModelCopyWith<$Res> get sender;
}

/// @nodoc
class _$NewsModelCopyWithImpl<$Res, $Val extends NewsModel>
    implements $NewsModelCopyWith<$Res> {
  _$NewsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? content = freezed,
    Object? createdAt = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? type = null,
    Object? postId = freezed,
    Object? roomId = freezed,
    Object? sender = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      fromUserId: null == fromUserId
          ? _value.fromUserId
          : fromUserId // ignore: cast_nullable_to_non_nullable
              as int,
      toUserId: null == toUserId
          ? _value.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NewsType,
      postId: freezed == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int?,
      roomId: freezed == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int?,
      sender: null == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as NewsSenderModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NewsSenderModelCopyWith<$Res> get sender {
    return $NewsSenderModelCopyWith<$Res>(_value.sender, (value) {
      return _then(_value.copyWith(sender: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NewsModelImplCopyWith<$Res>
    implements $NewsModelCopyWith<$Res> {
  factory _$$NewsModelImplCopyWith(
          _$NewsModelImpl value, $Res Function(_$NewsModelImpl) then) =
      __$$NewsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String title,
      String? content,
      DateTime createdAt,
      int fromUserId,
      int toUserId,
      NewsType type,
      int? postId,
      int? roomId,
      NewsSenderModel sender});

  @override
  $NewsSenderModelCopyWith<$Res> get sender;
}

/// @nodoc
class __$$NewsModelImplCopyWithImpl<$Res>
    extends _$NewsModelCopyWithImpl<$Res, _$NewsModelImpl>
    implements _$$NewsModelImplCopyWith<$Res> {
  __$$NewsModelImplCopyWithImpl(
      _$NewsModelImpl _value, $Res Function(_$NewsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? content = freezed,
    Object? createdAt = null,
    Object? fromUserId = null,
    Object? toUserId = null,
    Object? type = null,
    Object? postId = freezed,
    Object? roomId = freezed,
    Object? sender = null,
  }) {
    return _then(_$NewsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      fromUserId: null == fromUserId
          ? _value.fromUserId
          : fromUserId // ignore: cast_nullable_to_non_nullable
              as int,
      toUserId: null == toUserId
          ? _value.toUserId
          : toUserId // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NewsType,
      postId: freezed == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int?,
      roomId: freezed == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int?,
      sender: null == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as NewsSenderModel,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$NewsModelImpl implements _NewsModel {
  const _$NewsModelImpl(
      {required this.id,
      required this.title,
      required this.content,
      required this.createdAt,
      required this.fromUserId,
      required this.toUserId,
      required this.type,
      required this.postId,
      required this.roomId,
      required this.sender});

  factory _$NewsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewsModelImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String? content;
  @override
  final DateTime createdAt;
  @override
  final int fromUserId;
  @override
  final int toUserId;
  @override
  final NewsType type;
  @override
  final int? postId;
  @override
  final int? roomId;
  @override
  final NewsSenderModel sender;

  @override
  String toString() {
    return 'NewsModel(id: $id, title: $title, content: $content, createdAt: $createdAt, fromUserId: $fromUserId, toUserId: $toUserId, type: $type, postId: $postId, roomId: $roomId, sender: $sender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.fromUserId, fromUserId) ||
                other.fromUserId == fromUserId) &&
            (identical(other.toUserId, toUserId) ||
                other.toUserId == toUserId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.sender, sender) || other.sender == sender));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, content, createdAt,
      fromUserId, toUserId, type, postId, roomId, sender);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsModelImplCopyWith<_$NewsModelImpl> get copyWith =>
      __$$NewsModelImplCopyWithImpl<_$NewsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewsModelImplToJson(
      this,
    );
  }
}

abstract class _NewsModel implements NewsModel {
  const factory _NewsModel(
      {required final int id,
      required final String title,
      required final String? content,
      required final DateTime createdAt,
      required final int fromUserId,
      required final int toUserId,
      required final NewsType type,
      required final int? postId,
      required final int? roomId,
      required final NewsSenderModel sender}) = _$NewsModelImpl;

  factory _NewsModel.fromJson(Map<String, dynamic> json) =
      _$NewsModelImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String? get content;
  @override
  DateTime get createdAt;
  @override
  int get fromUserId;
  @override
  int get toUserId;
  @override
  NewsType get type;
  @override
  int? get postId;
  @override
  int? get roomId;
  @override
  NewsSenderModel get sender;
  @override
  @JsonKey(ignore: true)
  _$$NewsModelImplCopyWith<_$NewsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NewsSenderModel _$NewsSenderModelFromJson(Map<String, dynamic> json) {
  return _NewsSenderModel.fromJson(json);
}

/// @nodoc
mixin _$NewsSenderModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NewsSenderModelCopyWith<NewsSenderModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsSenderModelCopyWith<$Res> {
  factory $NewsSenderModelCopyWith(
          NewsSenderModel value, $Res Function(NewsSenderModel) then) =
      _$NewsSenderModelCopyWithImpl<$Res, NewsSenderModel>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$NewsSenderModelCopyWithImpl<$Res, $Val extends NewsSenderModel>
    implements $NewsSenderModelCopyWith<$Res> {
  _$NewsSenderModelCopyWithImpl(this._value, this._then);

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
abstract class _$$NewsSenderModelImplCopyWith<$Res>
    implements $NewsSenderModelCopyWith<$Res> {
  factory _$$NewsSenderModelImplCopyWith(_$NewsSenderModelImpl value,
          $Res Function(_$NewsSenderModelImpl) then) =
      __$$NewsSenderModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$NewsSenderModelImplCopyWithImpl<$Res>
    extends _$NewsSenderModelCopyWithImpl<$Res, _$NewsSenderModelImpl>
    implements _$$NewsSenderModelImplCopyWith<$Res> {
  __$$NewsSenderModelImplCopyWithImpl(
      _$NewsSenderModelImpl _value, $Res Function(_$NewsSenderModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$NewsSenderModelImpl(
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

@jsonSerializable
class _$NewsSenderModelImpl implements _NewsSenderModel {
  const _$NewsSenderModelImpl({required this.id, required this.name});

  factory _$NewsSenderModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewsSenderModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'NewsSenderModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsSenderModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsSenderModelImplCopyWith<_$NewsSenderModelImpl> get copyWith =>
      __$$NewsSenderModelImplCopyWithImpl<_$NewsSenderModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewsSenderModelImplToJson(
      this,
    );
  }
}

abstract class _NewsSenderModel implements NewsSenderModel {
  const factory _NewsSenderModel(
      {required final int id,
      required final String name}) = _$NewsSenderModelImpl;

  factory _NewsSenderModel.fromJson(Map<String, dynamic> json) =
      _$NewsSenderModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$NewsSenderModelImplCopyWith<_$NewsSenderModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
