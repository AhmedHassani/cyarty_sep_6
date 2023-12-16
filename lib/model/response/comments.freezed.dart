// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comments.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

CommentModel _$CommentModelFromJson(Map<String, dynamic> json) {
  return _CommentModel.fromJson(json);
}

/// @nodoc
mixin _$CommentModel {
  int? get id => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  DateTime get commentedAt => throw _privateConstructorUsedError;
  CommentUserModel? get user => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentModelCopyWith<CommentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentModelCopyWith<$Res> {
  factory $CommentModelCopyWith(
          CommentModel value, $Res Function(CommentModel) then) =
      _$CommentModelCopyWithImpl<$Res, CommentModel>;
  @useResult
  $Res call(
      {int? id, String? content, DateTime commentedAt, CommentUserModel? user});

  $CommentUserModelCopyWith<$Res>? get user;
}

/// @nodoc
class _$CommentModelCopyWithImpl<$Res, $Val extends CommentModel>
    implements $CommentModelCopyWith<$Res> {
  _$CommentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? content = freezed,
    Object? commentedAt = null,
    Object? user = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      commentedAt: null == commentedAt
          ? _value.commentedAt
          : commentedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as CommentUserModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CommentUserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $CommentUserModelCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CommentModelImplCopyWith<$Res>
    implements $CommentModelCopyWith<$Res> {
  factory _$$CommentModelImplCopyWith(
          _$CommentModelImpl value, $Res Function(_$CommentModelImpl) then) =
      __$$CommentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id, String? content, DateTime commentedAt, CommentUserModel? user});

  @override
  $CommentUserModelCopyWith<$Res>? get user;
}

/// @nodoc
class __$$CommentModelImplCopyWithImpl<$Res>
    extends _$CommentModelCopyWithImpl<$Res, _$CommentModelImpl>
    implements _$$CommentModelImplCopyWith<$Res> {
  __$$CommentModelImplCopyWithImpl(
      _$CommentModelImpl _value, $Res Function(_$CommentModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? content = freezed,
    Object? commentedAt = null,
    Object? user = freezed,
  }) {
    return _then(_$CommentModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      commentedAt: null == commentedAt
          ? _value.commentedAt
          : commentedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as CommentUserModel?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CommentModelImpl implements _CommentModel {
  const _$CommentModelImpl(
      {required this.id,
      required this.content,
      required this.commentedAt,
      required this.user});

  factory _$CommentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? content;
  @override
  final DateTime commentedAt;
  @override
  final CommentUserModel? user;

  @override
  String toString() {
    return 'CommentModel(id: $id, content: $content, commentedAt: $commentedAt, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.commentedAt, commentedAt) ||
                other.commentedAt == commentedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, content, commentedAt, user);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentModelImplCopyWith<_$CommentModelImpl> get copyWith =>
      __$$CommentModelImplCopyWithImpl<_$CommentModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentModelImplToJson(
      this,
    );
  }
}

abstract class _CommentModel implements CommentModel {
  const factory _CommentModel(
      {required final int? id,
      required final String? content,
      required final DateTime commentedAt,
      required final CommentUserModel? user}) = _$CommentModelImpl;

  factory _CommentModel.fromJson(Map<String, dynamic> json) =
      _$CommentModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get content;
  @override
  DateTime get commentedAt;
  @override
  CommentUserModel? get user;
  @override
  @JsonKey(ignore: true)
  _$$CommentModelImplCopyWith<_$CommentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CommentUserModel _$CommentUserModelFromJson(Map<String, dynamic> json) {
  return _CommentUserModel.fromJson(json);
}

/// @nodoc
mixin _$CommentUserModel {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  UserType? get userType => throw _privateConstructorUsedError;
  List<dynamic>? get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentUserModelCopyWith<CommentUserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentUserModelCopyWith<$Res> {
  factory $CommentUserModelCopyWith(
          CommentUserModel value, $Res Function(CommentUserModel) then) =
      _$CommentUserModelCopyWithImpl<$Res, CommentUserModel>;
  @useResult
  $Res call({int? id, String? name, UserType? userType, List<dynamic>? images});
}

/// @nodoc
class _$CommentUserModelCopyWithImpl<$Res, $Val extends CommentUserModel>
    implements $CommentUserModelCopyWith<$Res> {
  _$CommentUserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? userType = freezed,
    Object? images = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType?,
      images: freezed == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentUserModelImplCopyWith<$Res>
    implements $CommentUserModelCopyWith<$Res> {
  factory _$$CommentUserModelImplCopyWith(_$CommentUserModelImpl value,
          $Res Function(_$CommentUserModelImpl) then) =
      __$$CommentUserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String? name, UserType? userType, List<dynamic>? images});
}

/// @nodoc
class __$$CommentUserModelImplCopyWithImpl<$Res>
    extends _$CommentUserModelCopyWithImpl<$Res, _$CommentUserModelImpl>
    implements _$$CommentUserModelImplCopyWith<$Res> {
  __$$CommentUserModelImplCopyWithImpl(_$CommentUserModelImpl _value,
      $Res Function(_$CommentUserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? userType = freezed,
    Object? images = freezed,
  }) {
    return _then(_$CommentUserModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType?,
      images: freezed == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CommentUserModelImpl implements _CommentUserModel {
  _$CommentUserModelImpl(
      {required this.id,
      required this.name,
      required this.userType,
      required final List<dynamic>? images})
      : _images = images;

  factory _$CommentUserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentUserModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  final UserType? userType;
  final List<dynamic>? _images;
  @override
  List<dynamic>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CommentUserModel(id: $id, name: $name, userType: $userType, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentUserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, userType,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentUserModelImplCopyWith<_$CommentUserModelImpl> get copyWith =>
      __$$CommentUserModelImplCopyWithImpl<_$CommentUserModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentUserModelImplToJson(
      this,
    );
  }
}

abstract class _CommentUserModel implements CommentUserModel {
  factory _CommentUserModel(
      {required final int? id,
      required final String? name,
      required final UserType? userType,
      required final List<dynamic>? images}) = _$CommentUserModelImpl;

  factory _CommentUserModel.fromJson(Map<String, dynamic> json) =
      _$CommentUserModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  UserType? get userType;
  @override
  List<dynamic>? get images;
  @override
  @JsonKey(ignore: true)
  _$$CommentUserModelImplCopyWith<_$CommentUserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
