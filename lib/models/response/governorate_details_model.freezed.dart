// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'governorate_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

GovernorateDetailsModel _$GovernorateDetailsModelFromJson(
    Map<String, dynamic> json) {
  return _GovernorateDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$GovernorateDetailsModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<GovernorateDetailsCityModel> get cities =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GovernorateDetailsModelCopyWith<GovernorateDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GovernorateDetailsModelCopyWith<$Res> {
  factory $GovernorateDetailsModelCopyWith(GovernorateDetailsModel value,
          $Res Function(GovernorateDetailsModel) then) =
      _$GovernorateDetailsModelCopyWithImpl<$Res, GovernorateDetailsModel>;
  @useResult
  $Res call({int id, String name, List<GovernorateDetailsCityModel> cities});
}

/// @nodoc
class _$GovernorateDetailsModelCopyWithImpl<$Res,
        $Val extends GovernorateDetailsModel>
    implements $GovernorateDetailsModelCopyWith<$Res> {
  _$GovernorateDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? cities = null,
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
      cities: null == cities
          ? _value.cities
          : cities // ignore: cast_nullable_to_non_nullable
              as List<GovernorateDetailsCityModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GovernorateDetailsModelImplCopyWith<$Res>
    implements $GovernorateDetailsModelCopyWith<$Res> {
  factory _$$GovernorateDetailsModelImplCopyWith(
          _$GovernorateDetailsModelImpl value,
          $Res Function(_$GovernorateDetailsModelImpl) then) =
      __$$GovernorateDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, List<GovernorateDetailsCityModel> cities});
}

/// @nodoc
class __$$GovernorateDetailsModelImplCopyWithImpl<$Res>
    extends _$GovernorateDetailsModelCopyWithImpl<$Res,
        _$GovernorateDetailsModelImpl>
    implements _$$GovernorateDetailsModelImplCopyWith<$Res> {
  __$$GovernorateDetailsModelImplCopyWithImpl(
      _$GovernorateDetailsModelImpl _value,
      $Res Function(_$GovernorateDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? cities = null,
  }) {
    return _then(_$GovernorateDetailsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      cities: null == cities
          ? _value._cities
          : cities // ignore: cast_nullable_to_non_nullable
              as List<GovernorateDetailsCityModel>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$GovernorateDetailsModelImpl implements _GovernorateDetailsModel {
  const _$GovernorateDetailsModelImpl(
      {required this.id,
      required this.name,
      required final List<GovernorateDetailsCityModel> cities})
      : _cities = cities;

  factory _$GovernorateDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GovernorateDetailsModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  final List<GovernorateDetailsCityModel> _cities;
  @override
  List<GovernorateDetailsCityModel> get cities {
    if (_cities is EqualUnmodifiableListView) return _cities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cities);
  }

  @override
  String toString() {
    return 'GovernorateDetailsModel(id: $id, name: $name, cities: $cities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GovernorateDetailsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._cities, _cities));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, const DeepCollectionEquality().hash(_cities));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GovernorateDetailsModelImplCopyWith<_$GovernorateDetailsModelImpl>
      get copyWith => __$$GovernorateDetailsModelImplCopyWithImpl<
          _$GovernorateDetailsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GovernorateDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _GovernorateDetailsModel implements GovernorateDetailsModel {
  const factory _GovernorateDetailsModel(
          {required final int id,
          required final String name,
          required final List<GovernorateDetailsCityModel> cities}) =
      _$GovernorateDetailsModelImpl;

  factory _GovernorateDetailsModel.fromJson(Map<String, dynamic> json) =
      _$GovernorateDetailsModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  List<GovernorateDetailsCityModel> get cities;
  @override
  @JsonKey(ignore: true)
  _$$GovernorateDetailsModelImplCopyWith<_$GovernorateDetailsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

GovernorateDetailsCityModel _$GovernorateDetailsCityModelFromJson(
    Map<String, dynamic> json) {
  return _GovernorateDetailsCityModel.fromJson(json);
}

/// @nodoc
mixin _$GovernorateDetailsCityModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get governorateId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GovernorateDetailsCityModelCopyWith<GovernorateDetailsCityModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GovernorateDetailsCityModelCopyWith<$Res> {
  factory $GovernorateDetailsCityModelCopyWith(
          GovernorateDetailsCityModel value,
          $Res Function(GovernorateDetailsCityModel) then) =
      _$GovernorateDetailsCityModelCopyWithImpl<$Res,
          GovernorateDetailsCityModel>;
  @useResult
  $Res call({int id, String name, int governorateId});
}

/// @nodoc
class _$GovernorateDetailsCityModelCopyWithImpl<$Res,
        $Val extends GovernorateDetailsCityModel>
    implements $GovernorateDetailsCityModelCopyWith<$Res> {
  _$GovernorateDetailsCityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? governorateId = null,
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
      governorateId: null == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GovernorateDetailsCityModelImplCopyWith<$Res>
    implements $GovernorateDetailsCityModelCopyWith<$Res> {
  factory _$$GovernorateDetailsCityModelImplCopyWith(
          _$GovernorateDetailsCityModelImpl value,
          $Res Function(_$GovernorateDetailsCityModelImpl) then) =
      __$$GovernorateDetailsCityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, int governorateId});
}

/// @nodoc
class __$$GovernorateDetailsCityModelImplCopyWithImpl<$Res>
    extends _$GovernorateDetailsCityModelCopyWithImpl<$Res,
        _$GovernorateDetailsCityModelImpl>
    implements _$$GovernorateDetailsCityModelImplCopyWith<$Res> {
  __$$GovernorateDetailsCityModelImplCopyWithImpl(
      _$GovernorateDetailsCityModelImpl _value,
      $Res Function(_$GovernorateDetailsCityModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? governorateId = null,
  }) {
    return _then(_$GovernorateDetailsCityModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      governorateId: null == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$GovernorateDetailsCityModelImpl
    implements _GovernorateDetailsCityModel {
  const _$GovernorateDetailsCityModelImpl(
      {required this.id, required this.name, required this.governorateId});

  factory _$GovernorateDetailsCityModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GovernorateDetailsCityModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final int governorateId;

  @override
  String toString() {
    return 'GovernorateDetailsCityModel(id: $id, name: $name, governorateId: $governorateId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GovernorateDetailsCityModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.governorateId, governorateId) ||
                other.governorateId == governorateId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, governorateId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GovernorateDetailsCityModelImplCopyWith<_$GovernorateDetailsCityModelImpl>
      get copyWith => __$$GovernorateDetailsCityModelImplCopyWithImpl<
          _$GovernorateDetailsCityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GovernorateDetailsCityModelImplToJson(
      this,
    );
  }
}

abstract class _GovernorateDetailsCityModel
    implements GovernorateDetailsCityModel {
  const factory _GovernorateDetailsCityModel(
      {required final int id,
      required final String name,
      required final int governorateId}) = _$GovernorateDetailsCityModelImpl;

  factory _GovernorateDetailsCityModel.fromJson(Map<String, dynamic> json) =
      _$GovernorateDetailsCityModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  int get governorateId;
  @override
  @JsonKey(ignore: true)
  _$$GovernorateDetailsCityModelImplCopyWith<_$GovernorateDetailsCityModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
