// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_add.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommentAddRequest _$CommentAddRequestFromJson(Map<String, dynamic> json) {
  return _CommentAddRequest.fromJson(json);
}

/// @nodoc
mixin _$CommentAddRequest {
  String get content => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentAddRequestCopyWith<CommentAddRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentAddRequestCopyWith<$Res> {
  factory $CommentAddRequestCopyWith(
          CommentAddRequest value, $Res Function(CommentAddRequest) then) =
      _$CommentAddRequestCopyWithImpl<$Res, CommentAddRequest>;
  @useResult
  $Res call({String content});
}

/// @nodoc
class _$CommentAddRequestCopyWithImpl<$Res, $Val extends CommentAddRequest>
    implements $CommentAddRequestCopyWith<$Res> {
  _$CommentAddRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
  }) {
    return _then(_value.copyWith(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentAddRequestImplCopyWith<$Res>
    implements $CommentAddRequestCopyWith<$Res> {
  factory _$$CommentAddRequestImplCopyWith(_$CommentAddRequestImpl value,
          $Res Function(_$CommentAddRequestImpl) then) =
      __$$CommentAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String content});
}

/// @nodoc
class __$$CommentAddRequestImplCopyWithImpl<$Res>
    extends _$CommentAddRequestCopyWithImpl<$Res, _$CommentAddRequestImpl>
    implements _$$CommentAddRequestImplCopyWith<$Res> {
  __$$CommentAddRequestImplCopyWithImpl(_$CommentAddRequestImpl _value,
      $Res Function(_$CommentAddRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
  }) {
    return _then(_$CommentAddRequestImpl(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CommentAddRequestImpl implements _CommentAddRequest {
  const _$CommentAddRequestImpl({required this.content});

  factory _$CommentAddRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentAddRequestImplFromJson(json);

  @override
  final String content;

  @override
  String toString() {
    return 'CommentAddRequest(content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentAddRequestImpl &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, content);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentAddRequestImplCopyWith<_$CommentAddRequestImpl> get copyWith =>
      __$$CommentAddRequestImplCopyWithImpl<_$CommentAddRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentAddRequestImplToJson(
      this,
    );
  }
}

abstract class _CommentAddRequest implements CommentAddRequest {
  const factory _CommentAddRequest({required final String content}) =
      _$CommentAddRequestImpl;

  factory _CommentAddRequest.fromJson(Map<String, dynamic> json) =
      _$CommentAddRequestImpl.fromJson;

  @override
  String get content;
  @override
  @JsonKey(ignore: true)
  _$$CommentAddRequestImplCopyWith<_$CommentAddRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CommentAddResponse _$CommentAddResponseFromJson(Map<String, dynamic> json) {
  return _CommentAddResponse.fromJson(json);
}

/// @nodoc
mixin _$CommentAddResponse {
  String get content => throw _privateConstructorUsedError;
  int get postId => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommentAddResponseCopyWith<CommentAddResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentAddResponseCopyWith<$Res> {
  factory $CommentAddResponseCopyWith(
          CommentAddResponse value, $Res Function(CommentAddResponse) then) =
      _$CommentAddResponseCopyWithImpl<$Res, CommentAddResponse>;
  @useResult
  $Res call(
      {String content,
      int postId,
      int userId,
      DateTime updatedAt,
      DateTime createdAt,
      int id});
}

/// @nodoc
class _$CommentAddResponseCopyWithImpl<$Res, $Val extends CommentAddResponse>
    implements $CommentAddResponseCopyWith<$Res> {
  _$CommentAddResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? postId = null,
    Object? userId = null,
    Object? updatedAt = null,
    Object? createdAt = null,
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentAddResponseImplCopyWith<$Res>
    implements $CommentAddResponseCopyWith<$Res> {
  factory _$$CommentAddResponseImplCopyWith(_$CommentAddResponseImpl value,
          $Res Function(_$CommentAddResponseImpl) then) =
      __$$CommentAddResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String content,
      int postId,
      int userId,
      DateTime updatedAt,
      DateTime createdAt,
      int id});
}

/// @nodoc
class __$$CommentAddResponseImplCopyWithImpl<$Res>
    extends _$CommentAddResponseCopyWithImpl<$Res, _$CommentAddResponseImpl>
    implements _$$CommentAddResponseImplCopyWith<$Res> {
  __$$CommentAddResponseImplCopyWithImpl(_$CommentAddResponseImpl _value,
      $Res Function(_$CommentAddResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? postId = null,
    Object? userId = null,
    Object? updatedAt = null,
    Object? createdAt = null,
    Object? id = null,
  }) {
    return _then(_$CommentAddResponseImpl(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CommentAddResponseImpl implements _CommentAddResponse {
  const _$CommentAddResponseImpl(
      {required this.content,
      required this.postId,
      required this.userId,
      required this.updatedAt,
      required this.createdAt,
      required this.id});

  factory _$CommentAddResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentAddResponseImplFromJson(json);

  @override
  final String content;
  @override
  final int postId;
  @override
  final int userId;
  @override
  final DateTime updatedAt;
  @override
  final DateTime createdAt;
  @override
  final int id;

  @override
  String toString() {
    return 'CommentAddResponse(content: $content, postId: $postId, userId: $userId, updatedAt: $updatedAt, createdAt: $createdAt, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentAddResponseImpl &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, content, postId, userId, updatedAt, createdAt, id);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentAddResponseImplCopyWith<_$CommentAddResponseImpl> get copyWith =>
      __$$CommentAddResponseImplCopyWithImpl<_$CommentAddResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentAddResponseImplToJson(
      this,
    );
  }
}

abstract class _CommentAddResponse implements CommentAddResponse {
  const factory _CommentAddResponse(
      {required final String content,
      required final int postId,
      required final int userId,
      required final DateTime updatedAt,
      required final DateTime createdAt,
      required final int id}) = _$CommentAddResponseImpl;

  factory _CommentAddResponse.fromJson(Map<String, dynamic> json) =
      _$CommentAddResponseImpl.fromJson;

  @override
  String get content;
  @override
  int get postId;
  @override
  int get userId;
  @override
  DateTime get updatedAt;
  @override
  DateTime get createdAt;
  @override
  int get id;
  @override
  @JsonKey(ignore: true)
  _$$CommentAddResponseImplCopyWith<_$CommentAddResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
