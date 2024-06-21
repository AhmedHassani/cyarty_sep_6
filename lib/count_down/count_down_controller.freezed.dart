// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'count_down_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CountDownValue _$CountDownValueFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'inProgress':
      return CountDownValueValueInProgress.fromJson(json);
    case 'finished':
      return CountDownValueValueFinished.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'CountDownValue',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$CountDownValue {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Duration duration) inProgress,
    required TResult Function() finished,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Duration duration)? inProgress,
    TResult? Function()? finished,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Duration duration)? inProgress,
    TResult Function()? finished,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CountDownValueValueInProgress value) inProgress,
    required TResult Function(CountDownValueValueFinished value) finished,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CountDownValueValueInProgress value)? inProgress,
    TResult? Function(CountDownValueValueFinished value)? finished,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CountDownValueValueInProgress value)? inProgress,
    TResult Function(CountDownValueValueFinished value)? finished,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CountDownValueCopyWith<$Res> {
  factory $CountDownValueCopyWith(
          CountDownValue value, $Res Function(CountDownValue) then) =
      _$CountDownValueCopyWithImpl<$Res, CountDownValue>;
}

/// @nodoc
class _$CountDownValueCopyWithImpl<$Res, $Val extends CountDownValue>
    implements $CountDownValueCopyWith<$Res> {
  _$CountDownValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$CountDownValueValueInProgressImplCopyWith<$Res> {
  factory _$$CountDownValueValueInProgressImplCopyWith(
          _$CountDownValueValueInProgressImpl value,
          $Res Function(_$CountDownValueValueInProgressImpl) then) =
      __$$CountDownValueValueInProgressImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Duration duration});
}

/// @nodoc
class __$$CountDownValueValueInProgressImplCopyWithImpl<$Res>
    extends _$CountDownValueCopyWithImpl<$Res,
        _$CountDownValueValueInProgressImpl>
    implements _$$CountDownValueValueInProgressImplCopyWith<$Res> {
  __$$CountDownValueValueInProgressImplCopyWithImpl(
      _$CountDownValueValueInProgressImpl _value,
      $Res Function(_$CountDownValueValueInProgressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
  }) {
    return _then(_$CountDownValueValueInProgressImpl(
      null == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CountDownValueValueInProgressImpl
    implements CountDownValueValueInProgress {
  const _$CountDownValueValueInProgressImpl(this.duration,
      {final String? $type})
      : $type = $type ?? 'inProgress';

  factory _$CountDownValueValueInProgressImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CountDownValueValueInProgressImplFromJson(json);

  @override
  final Duration duration;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'CountDownValue.inProgress(duration: $duration)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CountDownValueValueInProgressImpl &&
            (identical(other.duration, duration) ||
                other.duration == duration));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, duration);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CountDownValueValueInProgressImplCopyWith<
          _$CountDownValueValueInProgressImpl>
      get copyWith => __$$CountDownValueValueInProgressImplCopyWithImpl<
          _$CountDownValueValueInProgressImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Duration duration) inProgress,
    required TResult Function() finished,
  }) {
    return inProgress(duration);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Duration duration)? inProgress,
    TResult? Function()? finished,
  }) {
    return inProgress?.call(duration);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Duration duration)? inProgress,
    TResult Function()? finished,
    required TResult orElse(),
  }) {
    if (inProgress != null) {
      return inProgress(duration);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CountDownValueValueInProgress value) inProgress,
    required TResult Function(CountDownValueValueFinished value) finished,
  }) {
    return inProgress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CountDownValueValueInProgress value)? inProgress,
    TResult? Function(CountDownValueValueFinished value)? finished,
  }) {
    return inProgress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CountDownValueValueInProgress value)? inProgress,
    TResult Function(CountDownValueValueFinished value)? finished,
    required TResult orElse(),
  }) {
    if (inProgress != null) {
      return inProgress(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CountDownValueValueInProgressImplToJson(
      this,
    );
  }
}

abstract class CountDownValueValueInProgress implements CountDownValue {
  const factory CountDownValueValueInProgress(final Duration duration) =
      _$CountDownValueValueInProgressImpl;

  factory CountDownValueValueInProgress.fromJson(Map<String, dynamic> json) =
      _$CountDownValueValueInProgressImpl.fromJson;

  Duration get duration;
  @JsonKey(ignore: true)
  _$$CountDownValueValueInProgressImplCopyWith<
          _$CountDownValueValueInProgressImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CountDownValueValueFinishedImplCopyWith<$Res> {
  factory _$$CountDownValueValueFinishedImplCopyWith(
          _$CountDownValueValueFinishedImpl value,
          $Res Function(_$CountDownValueValueFinishedImpl) then) =
      __$$CountDownValueValueFinishedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CountDownValueValueFinishedImplCopyWithImpl<$Res>
    extends _$CountDownValueCopyWithImpl<$Res,
        _$CountDownValueValueFinishedImpl>
    implements _$$CountDownValueValueFinishedImplCopyWith<$Res> {
  __$$CountDownValueValueFinishedImplCopyWithImpl(
      _$CountDownValueValueFinishedImpl _value,
      $Res Function(_$CountDownValueValueFinishedImpl) _then)
      : super(_value, _then);
}

/// @nodoc
@JsonSerializable()
class _$CountDownValueValueFinishedImpl implements CountDownValueValueFinished {
  const _$CountDownValueValueFinishedImpl({final String? $type})
      : $type = $type ?? 'finished';

  factory _$CountDownValueValueFinishedImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CountDownValueValueFinishedImplFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'CountDownValue.finished()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CountDownValueValueFinishedImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(Duration duration) inProgress,
    required TResult Function() finished,
  }) {
    return finished();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(Duration duration)? inProgress,
    TResult? Function()? finished,
  }) {
    return finished?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(Duration duration)? inProgress,
    TResult Function()? finished,
    required TResult orElse(),
  }) {
    if (finished != null) {
      return finished();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CountDownValueValueInProgress value) inProgress,
    required TResult Function(CountDownValueValueFinished value) finished,
  }) {
    return finished(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CountDownValueValueInProgress value)? inProgress,
    TResult? Function(CountDownValueValueFinished value)? finished,
  }) {
    return finished?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CountDownValueValueInProgress value)? inProgress,
    TResult Function(CountDownValueValueFinished value)? finished,
    required TResult orElse(),
  }) {
    if (finished != null) {
      return finished(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CountDownValueValueFinishedImplToJson(
      this,
    );
  }
}

abstract class CountDownValueValueFinished implements CountDownValue {
  const factory CountDownValueValueFinished() =
      _$CountDownValueValueFinishedImpl;

  factory CountDownValueValueFinished.fromJson(Map<String, dynamic> json) =
      _$CountDownValueValueFinishedImpl.fromJson;
}
