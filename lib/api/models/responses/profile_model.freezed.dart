// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) {
  return _ProfileModel.fromJson(json);
}

/// @nodoc
mixin _$ProfileModel {
  int get id => throw _privateConstructorUsedError;
  String? get token => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  UserType get type => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  ProfileServiceTypeModel? get serviceType =>
      throw _privateConstructorUsedError;
  ProfileServiceModel? get service => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileModelCopyWith<ProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileModelCopyWith<$Res> {
  factory $ProfileModelCopyWith(
          ProfileModel value, $Res Function(ProfileModel) then) =
      _$ProfileModelCopyWithImpl<$Res, ProfileModel>;
  @useResult
  $Res call(
      {int id,
      String? token,
      String name,
      UserType type,
      String phone,
      String? email,
      List<String> images,
      ProfileServiceTypeModel? serviceType,
      ProfileServiceModel? service});

  $ProfileServiceTypeModelCopyWith<$Res>? get serviceType;
  $ProfileServiceModelCopyWith<$Res>? get service;
}

/// @nodoc
class _$ProfileModelCopyWithImpl<$Res, $Val extends ProfileModel>
    implements $ProfileModelCopyWith<$Res> {
  _$ProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? token = freezed,
    Object? name = null,
    Object? type = null,
    Object? phone = null,
    Object? email = freezed,
    Object? images = null,
    Object? serviceType = freezed,
    Object? service = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as UserType,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      serviceType: freezed == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as ProfileServiceTypeModel?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as ProfileServiceModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProfileServiceTypeModelCopyWith<$Res>? get serviceType {
    if (_value.serviceType == null) {
      return null;
    }

    return $ProfileServiceTypeModelCopyWith<$Res>(_value.serviceType!, (value) {
      return _then(_value.copyWith(serviceType: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ProfileServiceModelCopyWith<$Res>? get service {
    if (_value.service == null) {
      return null;
    }

    return $ProfileServiceModelCopyWith<$Res>(_value.service!, (value) {
      return _then(_value.copyWith(service: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProfileModelImplCopyWith<$Res>
    implements $ProfileModelCopyWith<$Res> {
  factory _$$ProfileModelImplCopyWith(
          _$ProfileModelImpl value, $Res Function(_$ProfileModelImpl) then) =
      __$$ProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? token,
      String name,
      UserType type,
      String phone,
      String? email,
      List<String> images,
      ProfileServiceTypeModel? serviceType,
      ProfileServiceModel? service});

  @override
  $ProfileServiceTypeModelCopyWith<$Res>? get serviceType;
  @override
  $ProfileServiceModelCopyWith<$Res>? get service;
}

/// @nodoc
class __$$ProfileModelImplCopyWithImpl<$Res>
    extends _$ProfileModelCopyWithImpl<$Res, _$ProfileModelImpl>
    implements _$$ProfileModelImplCopyWith<$Res> {
  __$$ProfileModelImplCopyWithImpl(
      _$ProfileModelImpl _value, $Res Function(_$ProfileModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? token = freezed,
    Object? name = null,
    Object? type = null,
    Object? phone = null,
    Object? email = freezed,
    Object? images = null,
    Object? serviceType = freezed,
    Object? service = freezed,
  }) {
    return _then(_$ProfileModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as UserType,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      serviceType: freezed == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as ProfileServiceTypeModel?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as ProfileServiceModel?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ProfileModelImpl implements _ProfileModel {
  const _$ProfileModelImpl(
      {required this.id,
      required this.token,
      required this.name,
      required this.type,
      required this.phone,
      required this.email,
      required final List<String> images,
      required this.serviceType,
      required this.service})
      : _images = images;

  factory _$ProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? token;
  @override
  final String name;
  @override
  final UserType type;
  @override
  final String phone;
  @override
  final String? email;
  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final ProfileServiceTypeModel? serviceType;
  @override
  final ProfileServiceModel? service;

  @override
  String toString() {
    return 'ProfileModel(id: $id, token: $token, name: $name, type: $type, phone: $phone, email: $email, images: $images, serviceType: $serviceType, service: $service)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.service, service) || other.service == service));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      token,
      name,
      type,
      phone,
      email,
      const DeepCollectionEquality().hash(_images),
      serviceType,
      service);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileModelImplCopyWith<_$ProfileModelImpl> get copyWith =>
      __$$ProfileModelImplCopyWithImpl<_$ProfileModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileModelImplToJson(
      this,
    );
  }
}

abstract class _ProfileModel implements ProfileModel {
  const factory _ProfileModel(
      {required final int id,
      required final String? token,
      required final String name,
      required final UserType type,
      required final String phone,
      required final String? email,
      required final List<String> images,
      required final ProfileServiceTypeModel? serviceType,
      required final ProfileServiceModel? service}) = _$ProfileModelImpl;

  factory _ProfileModel.fromJson(Map<String, dynamic> json) =
      _$ProfileModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get token;
  @override
  String get name;
  @override
  UserType get type;
  @override
  String get phone;
  @override
  String? get email;
  @override
  List<String> get images;
  @override
  ProfileServiceTypeModel? get serviceType;
  @override
  ProfileServiceModel? get service;
  @override
  @JsonKey(ignore: true)
  _$$ProfileModelImplCopyWith<_$ProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfileServiceTypeModel _$ProfileServiceTypeModelFromJson(
    Map<String, dynamic> json) {
  return _ProfileServiceTypeModel.fromJson(json);
}

/// @nodoc
mixin _$ProfileServiceTypeModel {
  int get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get imagePath => throw _privateConstructorUsedError;
  ProfilePivotModel? get pivot => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileServiceTypeModelCopyWith<ProfileServiceTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileServiceTypeModelCopyWith<$Res> {
  factory $ProfileServiceTypeModelCopyWith(ProfileServiceTypeModel value,
          $Res Function(ProfileServiceTypeModel) then) =
      _$ProfileServiceTypeModelCopyWithImpl<$Res, ProfileServiceTypeModel>;
  @useResult
  $Res call(
      {int id,
      String? name,
      String? description,
      String? imagePath,
      ProfilePivotModel? pivot});

  $ProfilePivotModelCopyWith<$Res>? get pivot;
}

/// @nodoc
class _$ProfileServiceTypeModelCopyWithImpl<$Res,
        $Val extends ProfileServiceTypeModel>
    implements $ProfileServiceTypeModelCopyWith<$Res> {
  _$ProfileServiceTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? description = freezed,
    Object? imagePath = freezed,
    Object? pivot = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imagePath: freezed == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      pivot: freezed == pivot
          ? _value.pivot
          : pivot // ignore: cast_nullable_to_non_nullable
              as ProfilePivotModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProfilePivotModelCopyWith<$Res>? get pivot {
    if (_value.pivot == null) {
      return null;
    }

    return $ProfilePivotModelCopyWith<$Res>(_value.pivot!, (value) {
      return _then(_value.copyWith(pivot: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProfileServiceTypeModelImplCopyWith<$Res>
    implements $ProfileServiceTypeModelCopyWith<$Res> {
  factory _$$ProfileServiceTypeModelImplCopyWith(
          _$ProfileServiceTypeModelImpl value,
          $Res Function(_$ProfileServiceTypeModelImpl) then) =
      __$$ProfileServiceTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? name,
      String? description,
      String? imagePath,
      ProfilePivotModel? pivot});

  @override
  $ProfilePivotModelCopyWith<$Res>? get pivot;
}

/// @nodoc
class __$$ProfileServiceTypeModelImplCopyWithImpl<$Res>
    extends _$ProfileServiceTypeModelCopyWithImpl<$Res,
        _$ProfileServiceTypeModelImpl>
    implements _$$ProfileServiceTypeModelImplCopyWith<$Res> {
  __$$ProfileServiceTypeModelImplCopyWithImpl(
      _$ProfileServiceTypeModelImpl _value,
      $Res Function(_$ProfileServiceTypeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? description = freezed,
    Object? imagePath = freezed,
    Object? pivot = freezed,
  }) {
    return _then(_$ProfileServiceTypeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imagePath: freezed == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      pivot: freezed == pivot
          ? _value.pivot
          : pivot // ignore: cast_nullable_to_non_nullable
              as ProfilePivotModel?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ProfileServiceTypeModelImpl implements _ProfileServiceTypeModel {
  const _$ProfileServiceTypeModelImpl(
      {required this.id,
      required this.name,
      required this.description,
      required this.imagePath,
      required this.pivot});

  factory _$ProfileServiceTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileServiceTypeModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? imagePath;
  @override
  final ProfilePivotModel? pivot;

  @override
  String toString() {
    return 'ProfileServiceTypeModel(id: $id, name: $name, description: $description, imagePath: $imagePath, pivot: $pivot)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileServiceTypeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.pivot, pivot) || other.pivot == pivot));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, description, imagePath, pivot);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileServiceTypeModelImplCopyWith<_$ProfileServiceTypeModelImpl>
      get copyWith => __$$ProfileServiceTypeModelImplCopyWithImpl<
          _$ProfileServiceTypeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileServiceTypeModelImplToJson(
      this,
    );
  }
}

abstract class _ProfileServiceTypeModel implements ProfileServiceTypeModel {
  const factory _ProfileServiceTypeModel(
      {required final int id,
      required final String? name,
      required final String? description,
      required final String? imagePath,
      required final ProfilePivotModel? pivot}) = _$ProfileServiceTypeModelImpl;

  factory _ProfileServiceTypeModel.fromJson(Map<String, dynamic> json) =
      _$ProfileServiceTypeModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get name;
  @override
  String? get description;
  @override
  String? get imagePath;
  @override
  ProfilePivotModel? get pivot;
  @override
  @JsonKey(ignore: true)
  _$$ProfileServiceTypeModelImplCopyWith<_$ProfileServiceTypeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ProfilePivotModel _$ProfilePivotModelFromJson(Map<String, dynamic> json) {
  return _ProfilePivotModel.fromJson(json);
}

/// @nodoc
mixin _$ProfilePivotModel {
  int? get userId => throw _privateConstructorUsedError;
  int? get serviceId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfilePivotModelCopyWith<ProfilePivotModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfilePivotModelCopyWith<$Res> {
  factory $ProfilePivotModelCopyWith(
          ProfilePivotModel value, $Res Function(ProfilePivotModel) then) =
      _$ProfilePivotModelCopyWithImpl<$Res, ProfilePivotModel>;
  @useResult
  $Res call({int? userId, int? serviceId});
}

/// @nodoc
class _$ProfilePivotModelCopyWithImpl<$Res, $Val extends ProfilePivotModel>
    implements $ProfilePivotModelCopyWith<$Res> {
  _$ProfilePivotModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? serviceId = freezed,
  }) {
    return _then(_value.copyWith(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceId: freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfilePivotModelImplCopyWith<$Res>
    implements $ProfilePivotModelCopyWith<$Res> {
  factory _$$ProfilePivotModelImplCopyWith(_$ProfilePivotModelImpl value,
          $Res Function(_$ProfilePivotModelImpl) then) =
      __$$ProfilePivotModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? userId, int? serviceId});
}

/// @nodoc
class __$$ProfilePivotModelImplCopyWithImpl<$Res>
    extends _$ProfilePivotModelCopyWithImpl<$Res, _$ProfilePivotModelImpl>
    implements _$$ProfilePivotModelImplCopyWith<$Res> {
  __$$ProfilePivotModelImplCopyWithImpl(_$ProfilePivotModelImpl _value,
      $Res Function(_$ProfilePivotModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? serviceId = freezed,
  }) {
    return _then(_$ProfilePivotModelImpl(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceId: freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ProfilePivotModelImpl implements _ProfilePivotModel {
  const _$ProfilePivotModelImpl(
      {required this.userId, required this.serviceId});

  factory _$ProfilePivotModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfilePivotModelImplFromJson(json);

  @override
  final int? userId;
  @override
  final int? serviceId;

  @override
  String toString() {
    return 'ProfilePivotModel(userId: $userId, serviceId: $serviceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfilePivotModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, serviceId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfilePivotModelImplCopyWith<_$ProfilePivotModelImpl> get copyWith =>
      __$$ProfilePivotModelImplCopyWithImpl<_$ProfilePivotModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfilePivotModelImplToJson(
      this,
    );
  }
}

abstract class _ProfilePivotModel implements ProfilePivotModel {
  const factory _ProfilePivotModel(
      {required final int? userId,
      required final int? serviceId}) = _$ProfilePivotModelImpl;

  factory _ProfilePivotModel.fromJson(Map<String, dynamic> json) =
      _$ProfilePivotModelImpl.fromJson;

  @override
  int? get userId;
  @override
  int? get serviceId;
  @override
  @JsonKey(ignore: true)
  _$$ProfilePivotModelImplCopyWith<_$ProfilePivotModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfileServiceModel _$ProfileServiceModelFromJson(Map<String, dynamic> json) {
  return _ProfileServiceModel.fromJson(json);
}

/// @nodoc
mixin _$ProfileServiceModel {
  int get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  int? get governorateId => throw _privateConstructorUsedError;
  int? get cityId => throw _privateConstructorUsedError;
  int? get userId => throw _privateConstructorUsedError;
  int? get serviceTypeId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  List<ProfileServiceImagesModel>? get images =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileServiceModelCopyWith<ProfileServiceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileServiceModelCopyWith<$Res> {
  factory $ProfileServiceModelCopyWith(
          ProfileServiceModel value, $Res Function(ProfileServiceModel) then) =
      _$ProfileServiceModelCopyWithImpl<$Res, ProfileServiceModel>;
  @useResult
  $Res call(
      {int id,
      String? name,
      String? address,
      String? phone,
      int? governorateId,
      int? cityId,
      int? userId,
      int? serviceTypeId,
      String? description,
      String? createdAt,
      String? updatedAt,
      List<ProfileServiceImagesModel>? images});
}

/// @nodoc
class _$ProfileServiceModelCopyWithImpl<$Res, $Val extends ProfileServiceModel>
    implements $ProfileServiceModelCopyWith<$Res> {
  _$ProfileServiceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? address = freezed,
    Object? phone = freezed,
    Object? governorateId = freezed,
    Object? cityId = freezed,
    Object? userId = freezed,
    Object? serviceTypeId = freezed,
    Object? description = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? images = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      governorateId: freezed == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int?,
      cityId: freezed == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceTypeId: freezed == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProfileServiceImagesModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileServiceModelImplCopyWith<$Res>
    implements $ProfileServiceModelCopyWith<$Res> {
  factory _$$ProfileServiceModelImplCopyWith(_$ProfileServiceModelImpl value,
          $Res Function(_$ProfileServiceModelImpl) then) =
      __$$ProfileServiceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? name,
      String? address,
      String? phone,
      int? governorateId,
      int? cityId,
      int? userId,
      int? serviceTypeId,
      String? description,
      String? createdAt,
      String? updatedAt,
      List<ProfileServiceImagesModel>? images});
}

/// @nodoc
class __$$ProfileServiceModelImplCopyWithImpl<$Res>
    extends _$ProfileServiceModelCopyWithImpl<$Res, _$ProfileServiceModelImpl>
    implements _$$ProfileServiceModelImplCopyWith<$Res> {
  __$$ProfileServiceModelImplCopyWithImpl(_$ProfileServiceModelImpl _value,
      $Res Function(_$ProfileServiceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? address = freezed,
    Object? phone = freezed,
    Object? governorateId = freezed,
    Object? cityId = freezed,
    Object? userId = freezed,
    Object? serviceTypeId = freezed,
    Object? description = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? images = freezed,
  }) {
    return _then(_$ProfileServiceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      governorateId: freezed == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int?,
      cityId: freezed == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      serviceTypeId: freezed == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ProfileServiceImagesModel>?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ProfileServiceModelImpl implements _ProfileServiceModel {
  const _$ProfileServiceModelImpl(
      {required this.id,
      required this.name,
      required this.address,
      required this.phone,
      required this.governorateId,
      required this.cityId,
      required this.userId,
      required this.serviceTypeId,
      required this.description,
      required this.createdAt,
      required this.updatedAt,
      required final List<ProfileServiceImagesModel>? images})
      : _images = images;

  factory _$ProfileServiceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileServiceModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? name;
  @override
  final String? address;
  @override
  final String? phone;
  @override
  final int? governorateId;
  @override
  final int? cityId;
  @override
  final int? userId;
  @override
  final int? serviceTypeId;
  @override
  final String? description;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  final List<ProfileServiceImagesModel>? _images;
  @override
  List<ProfileServiceImagesModel>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ProfileServiceModel(id: $id, name: $name, address: $address, phone: $phone, governorateId: $governorateId, cityId: $cityId, userId: $userId, serviceTypeId: $serviceTypeId, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileServiceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.governorateId, governorateId) ||
                other.governorateId == governorateId) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      address,
      phone,
      governorateId,
      cityId,
      userId,
      serviceTypeId,
      description,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileServiceModelImplCopyWith<_$ProfileServiceModelImpl> get copyWith =>
      __$$ProfileServiceModelImplCopyWithImpl<_$ProfileServiceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileServiceModelImplToJson(
      this,
    );
  }
}

abstract class _ProfileServiceModel implements ProfileServiceModel {
  const factory _ProfileServiceModel(
          {required final int id,
          required final String? name,
          required final String? address,
          required final String? phone,
          required final int? governorateId,
          required final int? cityId,
          required final int? userId,
          required final int? serviceTypeId,
          required final String? description,
          required final String? createdAt,
          required final String? updatedAt,
          required final List<ProfileServiceImagesModel>? images}) =
      _$ProfileServiceModelImpl;

  factory _ProfileServiceModel.fromJson(Map<String, dynamic> json) =
      _$ProfileServiceModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get name;
  @override
  String? get address;
  @override
  String? get phone;
  @override
  int? get governorateId;
  @override
  int? get cityId;
  @override
  int? get userId;
  @override
  int? get serviceTypeId;
  @override
  String? get description;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  List<ProfileServiceImagesModel>? get images;
  @override
  @JsonKey(ignore: true)
  _$$ProfileServiceModelImplCopyWith<_$ProfileServiceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfileServiceImagesModel _$ProfileServiceImagesModelFromJson(
    Map<String, dynamic> json) {
  return _ProfileServiceImagesModel.fromJson(json);
}

/// @nodoc
mixin _$ProfileServiceImagesModel {
  int get id => throw _privateConstructorUsedError;
  int get serviceId => throw _privateConstructorUsedError;
  String get imagePath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileServiceImagesModelCopyWith<ProfileServiceImagesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileServiceImagesModelCopyWith<$Res> {
  factory $ProfileServiceImagesModelCopyWith(ProfileServiceImagesModel value,
          $Res Function(ProfileServiceImagesModel) then) =
      _$ProfileServiceImagesModelCopyWithImpl<$Res, ProfileServiceImagesModel>;
  @useResult
  $Res call({int id, int serviceId, String imagePath});
}

/// @nodoc
class _$ProfileServiceImagesModelCopyWithImpl<$Res,
        $Val extends ProfileServiceImagesModel>
    implements $ProfileServiceImagesModelCopyWith<$Res> {
  _$ProfileServiceImagesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceId = null,
    Object? imagePath = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      serviceId: null == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileServiceImagesModelImplCopyWith<$Res>
    implements $ProfileServiceImagesModelCopyWith<$Res> {
  factory _$$ProfileServiceImagesModelImplCopyWith(
          _$ProfileServiceImagesModelImpl value,
          $Res Function(_$ProfileServiceImagesModelImpl) then) =
      __$$ProfileServiceImagesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, int serviceId, String imagePath});
}

/// @nodoc
class __$$ProfileServiceImagesModelImplCopyWithImpl<$Res>
    extends _$ProfileServiceImagesModelCopyWithImpl<$Res,
        _$ProfileServiceImagesModelImpl>
    implements _$$ProfileServiceImagesModelImplCopyWith<$Res> {
  __$$ProfileServiceImagesModelImplCopyWithImpl(
      _$ProfileServiceImagesModelImpl _value,
      $Res Function(_$ProfileServiceImagesModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? serviceId = null,
    Object? imagePath = null,
  }) {
    return _then(_$ProfileServiceImagesModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      serviceId: null == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ProfileServiceImagesModelImpl extends _ProfileServiceImagesModel {
  const _$ProfileServiceImagesModelImpl(
      {required this.id, required this.serviceId, required this.imagePath})
      : super._();

  factory _$ProfileServiceImagesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileServiceImagesModelImplFromJson(json);

  @override
  final int id;
  @override
  final int serviceId;
  @override
  final String imagePath;

  @override
  String toString() {
    return 'ProfileServiceImagesModel(id: $id, serviceId: $serviceId, imagePath: $imagePath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileServiceImagesModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, serviceId, imagePath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileServiceImagesModelImplCopyWith<_$ProfileServiceImagesModelImpl>
      get copyWith => __$$ProfileServiceImagesModelImplCopyWithImpl<
          _$ProfileServiceImagesModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileServiceImagesModelImplToJson(
      this,
    );
  }
}

abstract class _ProfileServiceImagesModel extends ProfileServiceImagesModel {
  const factory _ProfileServiceImagesModel(
      {required final int id,
      required final int serviceId,
      required final String imagePath}) = _$ProfileServiceImagesModelImpl;
  const _ProfileServiceImagesModel._() : super._();

  factory _ProfileServiceImagesModel.fromJson(Map<String, dynamic> json) =
      _$ProfileServiceImagesModelImpl.fromJson;

  @override
  int get id;
  @override
  int get serviceId;
  @override
  String get imagePath;
  @override
  @JsonKey(ignore: true)
  _$$ProfileServiceImagesModelImplCopyWith<_$ProfileServiceImagesModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
