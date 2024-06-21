// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'brand_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BrandModel _$BrandModelFromJson(Map<String, dynamic> json) {
  return _BrandModel.fromJson(json);
}

/// @nodoc
mixin _$BrandModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<CarModelsModel> get models => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BrandModelCopyWith<BrandModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BrandModelCopyWith<$Res> {
  factory $BrandModelCopyWith(
          BrandModel value, $Res Function(BrandModel) then) =
      _$BrandModelCopyWithImpl<$Res, BrandModel>;
  @useResult
  $Res call({int id, String name, List<CarModelsModel> models});
}

/// @nodoc
class _$BrandModelCopyWithImpl<$Res, $Val extends BrandModel>
    implements $BrandModelCopyWith<$Res> {
  _$BrandModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? models = null,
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
      models: null == models
          ? _value.models
          : models // ignore: cast_nullable_to_non_nullable
              as List<CarModelsModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BrandModelImplCopyWith<$Res>
    implements $BrandModelCopyWith<$Res> {
  factory _$$BrandModelImplCopyWith(
          _$BrandModelImpl value, $Res Function(_$BrandModelImpl) then) =
      __$$BrandModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, List<CarModelsModel> models});
}

/// @nodoc
class __$$BrandModelImplCopyWithImpl<$Res>
    extends _$BrandModelCopyWithImpl<$Res, _$BrandModelImpl>
    implements _$$BrandModelImplCopyWith<$Res> {
  __$$BrandModelImplCopyWithImpl(
      _$BrandModelImpl _value, $Res Function(_$BrandModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? models = null,
  }) {
    return _then(_$BrandModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      models: null == models
          ? _value._models
          : models // ignore: cast_nullable_to_non_nullable
              as List<CarModelsModel>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$BrandModelImpl implements _BrandModel {
  const _$BrandModelImpl(
      {required this.id,
      required this.name,
      final List<CarModelsModel> models = const []})
      : _models = models;

  factory _$BrandModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  final List<CarModelsModel> _models;
  @override
  @JsonKey()
  List<CarModelsModel> get models {
    if (_models is EqualUnmodifiableListView) return _models;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_models);
  }

  @override
  String toString() {
    return 'BrandModel(id: $id, name: $name, models: $models)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._models, _models));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, const DeepCollectionEquality().hash(_models));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BrandModelImplCopyWith<_$BrandModelImpl> get copyWith =>
      __$$BrandModelImplCopyWithImpl<_$BrandModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BrandModelImplToJson(
      this,
    );
  }
}

abstract class _BrandModel implements BrandModel {
  const factory _BrandModel(
      {required final int id,
      required final String name,
      final List<CarModelsModel> models}) = _$BrandModelImpl;

  factory _BrandModel.fromJson(Map<String, dynamic> json) =
      _$BrandModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  List<CarModelsModel> get models;
  @override
  @JsonKey(ignore: true)
  _$$BrandModelImplCopyWith<_$BrandModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CarModelsModel _$CarModelsModelFromJson(Map<String, dynamic> json) {
  return _CarModelsModel.fromJson(json);
}

/// @nodoc
mixin _$CarModelsModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CarModelsModelCopyWith<CarModelsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarModelsModelCopyWith<$Res> {
  factory $CarModelsModelCopyWith(
          CarModelsModel value, $Res Function(CarModelsModel) then) =
      _$CarModelsModelCopyWithImpl<$Res, CarModelsModel>;
  @useResult
  $Res call({int id, String name, int brandId});
}

/// @nodoc
class _$CarModelsModelCopyWithImpl<$Res, $Val extends CarModelsModel>
    implements $CarModelsModelCopyWith<$Res> {
  _$CarModelsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? brandId = null,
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
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CarModelsModelImplCopyWith<$Res>
    implements $CarModelsModelCopyWith<$Res> {
  factory _$$CarModelsModelImplCopyWith(_$CarModelsModelImpl value,
          $Res Function(_$CarModelsModelImpl) then) =
      __$$CarModelsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, int brandId});
}

/// @nodoc
class __$$CarModelsModelImplCopyWithImpl<$Res>
    extends _$CarModelsModelCopyWithImpl<$Res, _$CarModelsModelImpl>
    implements _$$CarModelsModelImplCopyWith<$Res> {
  __$$CarModelsModelImplCopyWithImpl(
      _$CarModelsModelImpl _value, $Res Function(_$CarModelsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? brandId = null,
  }) {
    return _then(_$CarModelsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarModelsModelImpl implements _CarModelsModel {
  const _$CarModelsModelImpl(
      {required this.id, required this.name, required this.brandId});

  factory _$CarModelsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CarModelsModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final int brandId;

  @override
  String toString() {
    return 'CarModelsModel(id: $id, name: $name, brandId: $brandId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarModelsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.brandId, brandId) || other.brandId == brandId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, brandId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarModelsModelImplCopyWith<_$CarModelsModelImpl> get copyWith =>
      __$$CarModelsModelImplCopyWithImpl<_$CarModelsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CarModelsModelImplToJson(
      this,
    );
  }
}

abstract class _CarModelsModel implements CarModelsModel {
  const factory _CarModelsModel(
      {required final int id,
      required final String name,
      required final int brandId}) = _$CarModelsModelImpl;

  factory _CarModelsModel.fromJson(Map<String, dynamic> json) =
      _$CarModelsModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  int get brandId;
  @override
  @JsonKey(ignore: true)
  _$$CarModelsModelImplCopyWith<_$CarModelsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
