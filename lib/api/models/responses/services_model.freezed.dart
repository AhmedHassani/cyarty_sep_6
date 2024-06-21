// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'services_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ServiceDetailsModel _$ServiceDetailsModelFromJson(Map<String, dynamic> json) {
  return _ServiceDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceDetailsModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get serviceTypeId => throw _privateConstructorUsedError;
  int get governorateId => throw _privateConstructorUsedError;
  int get cityId => throw _privateConstructorUsedError;
  ServiceTypeModel get serviceType => throw _privateConstructorUsedError;
  List<ImageModel> get images => throw _privateConstructorUsedError;
  GovernorateModel get governorate => throw _privateConstructorUsedError;
  CityModel get city => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ServiceDetailsModelCopyWith<ServiceDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceDetailsModelCopyWith<$Res> {
  factory $ServiceDetailsModelCopyWith(
          ServiceDetailsModel value, $Res Function(ServiceDetailsModel) then) =
      _$ServiceDetailsModelCopyWithImpl<$Res, ServiceDetailsModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      String? address,
      String phone,
      String? description,
      int serviceTypeId,
      int governorateId,
      int cityId,
      ServiceTypeModel serviceType,
      List<ImageModel> images,
      GovernorateModel governorate,
      CityModel city});

  $ServiceTypeModelCopyWith<$Res> get serviceType;
  $GovernorateModelCopyWith<$Res> get governorate;
  $CityModelCopyWith<$Res> get city;
}

/// @nodoc
class _$ServiceDetailsModelCopyWithImpl<$Res, $Val extends ServiceDetailsModel>
    implements $ServiceDetailsModelCopyWith<$Res> {
  _$ServiceDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = freezed,
    Object? phone = null,
    Object? description = freezed,
    Object? serviceTypeId = null,
    Object? governorateId = null,
    Object? cityId = null,
    Object? serviceType = null,
    Object? images = null,
    Object? governorate = null,
    Object? city = null,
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
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      governorateId: null == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int,
      cityId: null == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as ServiceTypeModel,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ImageModel>,
      governorate: null == governorate
          ? _value.governorate
          : governorate // ignore: cast_nullable_to_non_nullable
              as GovernorateModel,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as CityModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ServiceTypeModelCopyWith<$Res> get serviceType {
    return $ServiceTypeModelCopyWith<$Res>(_value.serviceType, (value) {
      return _then(_value.copyWith(serviceType: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $GovernorateModelCopyWith<$Res> get governorate {
    return $GovernorateModelCopyWith<$Res>(_value.governorate, (value) {
      return _then(_value.copyWith(governorate: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $CityModelCopyWith<$Res> get city {
    return $CityModelCopyWith<$Res>(_value.city, (value) {
      return _then(_value.copyWith(city: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ServiceDetailsModelImplCopyWith<$Res>
    implements $ServiceDetailsModelCopyWith<$Res> {
  factory _$$ServiceDetailsModelImplCopyWith(_$ServiceDetailsModelImpl value,
          $Res Function(_$ServiceDetailsModelImpl) then) =
      __$$ServiceDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? address,
      String phone,
      String? description,
      int serviceTypeId,
      int governorateId,
      int cityId,
      ServiceTypeModel serviceType,
      List<ImageModel> images,
      GovernorateModel governorate,
      CityModel city});

  @override
  $ServiceTypeModelCopyWith<$Res> get serviceType;
  @override
  $GovernorateModelCopyWith<$Res> get governorate;
  @override
  $CityModelCopyWith<$Res> get city;
}

/// @nodoc
class __$$ServiceDetailsModelImplCopyWithImpl<$Res>
    extends _$ServiceDetailsModelCopyWithImpl<$Res, _$ServiceDetailsModelImpl>
    implements _$$ServiceDetailsModelImplCopyWith<$Res> {
  __$$ServiceDetailsModelImplCopyWithImpl(_$ServiceDetailsModelImpl _value,
      $Res Function(_$ServiceDetailsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = freezed,
    Object? phone = null,
    Object? description = freezed,
    Object? serviceTypeId = null,
    Object? governorateId = null,
    Object? cityId = null,
    Object? serviceType = null,
    Object? images = null,
    Object? governorate = null,
    Object? city = null,
  }) {
    return _then(_$ServiceDetailsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      governorateId: null == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int,
      cityId: null == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as ServiceTypeModel,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ImageModel>,
      governorate: null == governorate
          ? _value.governorate
          : governorate // ignore: cast_nullable_to_non_nullable
              as GovernorateModel,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as CityModel,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ServiceDetailsModelImpl implements _ServiceDetailsModel {
  const _$ServiceDetailsModelImpl(
      {required this.id,
      required this.name,
      required this.address,
      required this.phone,
      required this.description,
      required this.serviceTypeId,
      required this.governorateId,
      required this.cityId,
      required this.serviceType,
      required final List<ImageModel> images,
      required this.governorate,
      required this.city})
      : _images = images;

  factory _$ServiceDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceDetailsModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? address;
  @override
  final String phone;
  @override
  final String? description;
  @override
  final int serviceTypeId;
  @override
  final int governorateId;
  @override
  final int cityId;
  @override
  final ServiceTypeModel serviceType;
  final List<ImageModel> _images;
  @override
  List<ImageModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final GovernorateModel governorate;
  @override
  final CityModel city;

  @override
  String toString() {
    return 'ServiceDetailsModel(id: $id, name: $name, address: $address, phone: $phone, description: $description, serviceTypeId: $serviceTypeId, governorateId: $governorateId, cityId: $cityId, serviceType: $serviceType, images: $images, governorate: $governorate, city: $city)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceDetailsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
            (identical(other.governorateId, governorateId) ||
                other.governorateId == governorateId) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.governorate, governorate) ||
                other.governorate == governorate) &&
            (identical(other.city, city) || other.city == city));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      address,
      phone,
      description,
      serviceTypeId,
      governorateId,
      cityId,
      serviceType,
      const DeepCollectionEquality().hash(_images),
      governorate,
      city);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceDetailsModelImplCopyWith<_$ServiceDetailsModelImpl> get copyWith =>
      __$$ServiceDetailsModelImplCopyWithImpl<_$ServiceDetailsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceDetailsModelImplToJson(
      this,
    );
  }
}

abstract class _ServiceDetailsModel implements ServiceDetailsModel {
  const factory _ServiceDetailsModel(
      {required final int id,
      required final String name,
      required final String? address,
      required final String phone,
      required final String? description,
      required final int serviceTypeId,
      required final int governorateId,
      required final int cityId,
      required final ServiceTypeModel serviceType,
      required final List<ImageModel> images,
      required final GovernorateModel governorate,
      required final CityModel city}) = _$ServiceDetailsModelImpl;

  factory _ServiceDetailsModel.fromJson(Map<String, dynamic> json) =
      _$ServiceDetailsModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get address;
  @override
  String get phone;
  @override
  String? get description;
  @override
  int get serviceTypeId;
  @override
  int get governorateId;
  @override
  int get cityId;
  @override
  ServiceTypeModel get serviceType;
  @override
  List<ImageModel> get images;
  @override
  GovernorateModel get governorate;
  @override
  CityModel get city;
  @override
  @JsonKey(ignore: true)
  _$$ServiceDetailsModelImplCopyWith<_$ServiceDetailsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
