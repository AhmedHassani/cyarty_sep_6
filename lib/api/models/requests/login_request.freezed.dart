// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) {
  return _LoginRequest.fromJson(json);
}

/// @nodoc
mixin _$LoginRequest {
  String get phone => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginRequestCopyWith<LoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginRequestCopyWith<$Res> {
  factory $LoginRequestCopyWith(
          LoginRequest value, $Res Function(LoginRequest) then) =
      _$LoginRequestCopyWithImpl<$Res, LoginRequest>;
  @useResult
  $Res call({String phone, String password});
}

/// @nodoc
class _$LoginRequestCopyWithImpl<$Res, $Val extends LoginRequest>
    implements $LoginRequestCopyWith<$Res> {
  _$LoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginRequestImplCopyWith<$Res>
    implements $LoginRequestCopyWith<$Res> {
  factory _$$LoginRequestImplCopyWith(
          _$LoginRequestImpl value, $Res Function(_$LoginRequestImpl) then) =
      __$$LoginRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String phone, String password});
}

/// @nodoc
class __$$LoginRequestImplCopyWithImpl<$Res>
    extends _$LoginRequestCopyWithImpl<$Res, _$LoginRequestImpl>
    implements _$$LoginRequestImplCopyWith<$Res> {
  __$$LoginRequestImplCopyWithImpl(
      _$LoginRequestImpl _value, $Res Function(_$LoginRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? password = null,
  }) {
    return _then(_$LoginRequestImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$LoginRequestImpl implements _LoginRequest {
  const _$LoginRequestImpl({required this.phone, required this.password});

  factory _$LoginRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginRequestImplFromJson(json);

  @override
  final String phone;
  @override
  final String password;

  @override
  String toString() {
    return 'LoginRequest(phone: $phone, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginRequestImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, phone, password);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      __$$LoginRequestImplCopyWithImpl<_$LoginRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginRequestImplToJson(
      this,
    );
  }
}

abstract class _LoginRequest implements LoginRequest {
  const factory _LoginRequest(
      {required final String phone,
      required final String password}) = _$LoginRequestImpl;

  factory _LoginRequest.fromJson(Map<String, dynamic> json) =
      _$LoginRequestImpl.fromJson;

  @override
  String get phone;
  @override
  String get password;
  @override
  @JsonKey(ignore: true)
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) {
  return _LoginResponse.fromJson(json);
}

/// @nodoc
mixin _$LoginResponse {
  int get id => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  UserType get type => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get storagePrefix => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  String? get serviceId => throw _privateConstructorUsedError;
  LoginResponseServiceType? get serviceType =>
      throw _privateConstructorUsedError;
  LoginResponseService? get service => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginResponseCopyWith<LoginResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseCopyWith<$Res> {
  factory $LoginResponseCopyWith(
          LoginResponse value, $Res Function(LoginResponse) then) =
      _$LoginResponseCopyWithImpl<$Res, LoginResponse>;
  @useResult
  $Res call(
      {int id,
      String token,
      String name,
      UserType type,
      String phone,
      String? email,
      String? storagePrefix,
      List<String> images,
      String? serviceId,
      LoginResponseServiceType? serviceType,
      LoginResponseService? service});

  $LoginResponseServiceTypeCopyWith<$Res>? get serviceType;
  $LoginResponseServiceCopyWith<$Res>? get service;
}

/// @nodoc
class _$LoginResponseCopyWithImpl<$Res, $Val extends LoginResponse>
    implements $LoginResponseCopyWith<$Res> {
  _$LoginResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? token = null,
    Object? name = null,
    Object? type = null,
    Object? phone = null,
    Object? email = freezed,
    Object? storagePrefix = freezed,
    Object? images = null,
    Object? serviceId = freezed,
    Object? serviceType = freezed,
    Object? service = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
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
      storagePrefix: freezed == storagePrefix
          ? _value.storagePrefix
          : storagePrefix // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      serviceId: freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceType: freezed == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as LoginResponseServiceType?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as LoginResponseService?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LoginResponseServiceTypeCopyWith<$Res>? get serviceType {
    if (_value.serviceType == null) {
      return null;
    }

    return $LoginResponseServiceTypeCopyWith<$Res>(_value.serviceType!,
        (value) {
      return _then(_value.copyWith(serviceType: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LoginResponseServiceCopyWith<$Res>? get service {
    if (_value.service == null) {
      return null;
    }

    return $LoginResponseServiceCopyWith<$Res>(_value.service!, (value) {
      return _then(_value.copyWith(service: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginResponseImplCopyWith<$Res>
    implements $LoginResponseCopyWith<$Res> {
  factory _$$LoginResponseImplCopyWith(
          _$LoginResponseImpl value, $Res Function(_$LoginResponseImpl) then) =
      __$$LoginResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String token,
      String name,
      UserType type,
      String phone,
      String? email,
      String? storagePrefix,
      List<String> images,
      String? serviceId,
      LoginResponseServiceType? serviceType,
      LoginResponseService? service});

  @override
  $LoginResponseServiceTypeCopyWith<$Res>? get serviceType;
  @override
  $LoginResponseServiceCopyWith<$Res>? get service;
}

/// @nodoc
class __$$LoginResponseImplCopyWithImpl<$Res>
    extends _$LoginResponseCopyWithImpl<$Res, _$LoginResponseImpl>
    implements _$$LoginResponseImplCopyWith<$Res> {
  __$$LoginResponseImplCopyWithImpl(
      _$LoginResponseImpl _value, $Res Function(_$LoginResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? token = null,
    Object? name = null,
    Object? type = null,
    Object? phone = null,
    Object? email = freezed,
    Object? storagePrefix = freezed,
    Object? images = null,
    Object? serviceId = freezed,
    Object? serviceType = freezed,
    Object? service = freezed,
  }) {
    return _then(_$LoginResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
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
      storagePrefix: freezed == storagePrefix
          ? _value.storagePrefix
          : storagePrefix // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      serviceId: freezed == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceType: freezed == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as LoginResponseServiceType?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as LoginResponseService?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$LoginResponseImpl implements _LoginResponse {
  const _$LoginResponseImpl(
      {required this.id,
      required this.token,
      required this.name,
      required this.type,
      required this.phone,
      required this.email,
      required this.storagePrefix,
      required final List<String> images,
      required this.serviceId,
      required this.serviceType,
      required this.service})
      : _images = images;

  factory _$LoginResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String token;
  @override
  final String name;
  @override
  final UserType type;
  @override
  final String phone;
  @override
  final String? email;
  @override
  final String? storagePrefix;
  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final String? serviceId;
  @override
  final LoginResponseServiceType? serviceType;
  @override
  final LoginResponseService? service;

  @override
  String toString() {
    return 'LoginResponse(id: $id, token: $token, name: $name, type: $type, phone: $phone, email: $email, storagePrefix: $storagePrefix, images: $images, serviceId: $serviceId, serviceType: $serviceType, service: $service)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.storagePrefix, storagePrefix) ||
                other.storagePrefix == storagePrefix) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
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
      storagePrefix,
      const DeepCollectionEquality().hash(_images),
      serviceId,
      serviceType,
      service);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      __$$LoginResponseImplCopyWithImpl<_$LoginResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseImplToJson(
      this,
    );
  }
}

abstract class _LoginResponse implements LoginResponse {
  const factory _LoginResponse(
      {required final int id,
      required final String token,
      required final String name,
      required final UserType type,
      required final String phone,
      required final String? email,
      required final String? storagePrefix,
      required final List<String> images,
      required final String? serviceId,
      required final LoginResponseServiceType? serviceType,
      required final LoginResponseService? service}) = _$LoginResponseImpl;

  factory _LoginResponse.fromJson(Map<String, dynamic> json) =
      _$LoginResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get token;
  @override
  String get name;
  @override
  UserType get type;
  @override
  String get phone;
  @override
  String? get email;
  @override
  String? get storagePrefix;
  @override
  List<String> get images;
  @override
  String? get serviceId;
  @override
  LoginResponseServiceType? get serviceType;
  @override
  LoginResponseService? get service;
  @override
  @JsonKey(ignore: true)
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LoginResponseServiceType _$LoginResponseServiceTypeFromJson(
    Map<String, dynamic> json) {
  return _LoginResponseServiceType.fromJson(json);
}

/// @nodoc
mixin _$LoginResponseServiceType {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get nameEn => throw _privateConstructorUsedError;
  String get nameAr => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get imagePath => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginResponseServiceTypeCopyWith<LoginResponseServiceType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseServiceTypeCopyWith<$Res> {
  factory $LoginResponseServiceTypeCopyWith(LoginResponseServiceType value,
          $Res Function(LoginResponseServiceType) then) =
      _$LoginResponseServiceTypeCopyWithImpl<$Res, LoginResponseServiceType>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: "name") String nameEn,
      String nameAr,
      String description,
      String imagePath});
}

/// @nodoc
class _$LoginResponseServiceTypeCopyWithImpl<$Res,
        $Val extends LoginResponseServiceType>
    implements $LoginResponseServiceTypeCopyWith<$Res> {
  _$LoginResponseServiceTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nameEn = null,
    Object? nameAr = null,
    Object? description = null,
    Object? imagePath = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      nameEn: null == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String,
      nameAr: null == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginResponseServiceTypeImplCopyWith<$Res>
    implements $LoginResponseServiceTypeCopyWith<$Res> {
  factory _$$LoginResponseServiceTypeImplCopyWith(
          _$LoginResponseServiceTypeImpl value,
          $Res Function(_$LoginResponseServiceTypeImpl) then) =
      __$$LoginResponseServiceTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: "name") String nameEn,
      String nameAr,
      String description,
      String imagePath});
}

/// @nodoc
class __$$LoginResponseServiceTypeImplCopyWithImpl<$Res>
    extends _$LoginResponseServiceTypeCopyWithImpl<$Res,
        _$LoginResponseServiceTypeImpl>
    implements _$$LoginResponseServiceTypeImplCopyWith<$Res> {
  __$$LoginResponseServiceTypeImplCopyWithImpl(
      _$LoginResponseServiceTypeImpl _value,
      $Res Function(_$LoginResponseServiceTypeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nameEn = null,
    Object? nameAr = null,
    Object? description = null,
    Object? imagePath = null,
  }) {
    return _then(_$LoginResponseServiceTypeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      nameEn: null == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String,
      nameAr: null == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$LoginResponseServiceTypeImpl extends _LoginResponseServiceType {
  const _$LoginResponseServiceTypeImpl(
      {required this.id,
      @JsonKey(name: "name") required this.nameEn,
      required this.nameAr,
      required this.description,
      required this.imagePath})
      : super._();

  factory _$LoginResponseServiceTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseServiceTypeImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: "name")
  final String nameEn;
  @override
  final String nameAr;
  @override
  final String description;
  @override
  final String imagePath;

  @override
  String toString() {
    return 'LoginResponseServiceType(id: $id, nameEn: $nameEn, nameAr: $nameAr, description: $description, imagePath: $imagePath)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseServiceTypeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nameEn, nameEn) || other.nameEn == nameEn) &&
            (identical(other.nameAr, nameAr) || other.nameAr == nameAr) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, nameEn, nameAr, description, imagePath);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseServiceTypeImplCopyWith<_$LoginResponseServiceTypeImpl>
      get copyWith => __$$LoginResponseServiceTypeImplCopyWithImpl<
          _$LoginResponseServiceTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseServiceTypeImplToJson(
      this,
    );
  }
}

abstract class _LoginResponseServiceType extends LoginResponseServiceType {
  const factory _LoginResponseServiceType(
      {required final int id,
      @JsonKey(name: "name") required final String nameEn,
      required final String nameAr,
      required final String description,
      required final String imagePath}) = _$LoginResponseServiceTypeImpl;
  const _LoginResponseServiceType._() : super._();

  factory _LoginResponseServiceType.fromJson(Map<String, dynamic> json) =
      _$LoginResponseServiceTypeImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: "name")
  String get nameEn;
  @override
  String get nameAr;
  @override
  String get description;
  @override
  String get imagePath;
  @override
  @JsonKey(ignore: true)
  _$$LoginResponseServiceTypeImplCopyWith<_$LoginResponseServiceTypeImpl>
      get copyWith => throw _privateConstructorUsedError;
}

LoginResponseService _$LoginResponseServiceFromJson(Map<String, dynamic> json) {
  return _LoginResponseService.fromJson(json);
}

/// @nodoc
mixin _$LoginResponseService {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  int get governorateId => throw _privateConstructorUsedError;
  int get cityId => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  int get serviceTypeId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginResponseServiceCopyWith<LoginResponseService> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseServiceCopyWith<$Res> {
  factory $LoginResponseServiceCopyWith(LoginResponseService value,
          $Res Function(LoginResponseService) then) =
      _$LoginResponseServiceCopyWithImpl<$Res, LoginResponseService>;
  @useResult
  $Res call(
      {int id,
      String name,
      String? address,
      String phone,
      int governorateId,
      int cityId,
      int userId,
      int serviceTypeId,
      String? description,
      List<String> images});
}

/// @nodoc
class _$LoginResponseServiceCopyWithImpl<$Res,
        $Val extends LoginResponseService>
    implements $LoginResponseServiceCopyWith<$Res> {
  _$LoginResponseServiceCopyWithImpl(this._value, this._then);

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
    Object? governorateId = null,
    Object? cityId = null,
    Object? userId = null,
    Object? serviceTypeId = null,
    Object? description = freezed,
    Object? images = null,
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
      governorateId: null == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int,
      cityId: null == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginResponseServiceImplCopyWith<$Res>
    implements $LoginResponseServiceCopyWith<$Res> {
  factory _$$LoginResponseServiceImplCopyWith(_$LoginResponseServiceImpl value,
          $Res Function(_$LoginResponseServiceImpl) then) =
      __$$LoginResponseServiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? address,
      String phone,
      int governorateId,
      int cityId,
      int userId,
      int serviceTypeId,
      String? description,
      List<String> images});
}

/// @nodoc
class __$$LoginResponseServiceImplCopyWithImpl<$Res>
    extends _$LoginResponseServiceCopyWithImpl<$Res, _$LoginResponseServiceImpl>
    implements _$$LoginResponseServiceImplCopyWith<$Res> {
  __$$LoginResponseServiceImplCopyWithImpl(_$LoginResponseServiceImpl _value,
      $Res Function(_$LoginResponseServiceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = freezed,
    Object? phone = null,
    Object? governorateId = null,
    Object? cityId = null,
    Object? userId = null,
    Object? serviceTypeId = null,
    Object? description = freezed,
    Object? images = null,
  }) {
    return _then(_$LoginResponseServiceImpl(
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
      governorateId: null == governorateId
          ? _value.governorateId
          : governorateId // ignore: cast_nullable_to_non_nullable
              as int,
      cityId: null == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$LoginResponseServiceImpl implements _LoginResponseService {
  const _$LoginResponseServiceImpl(
      {required this.id,
      required this.name,
      required this.address,
      required this.phone,
      required this.governorateId,
      required this.cityId,
      required this.userId,
      required this.serviceTypeId,
      required this.description,
      required final List<String> images})
      : _images = images;

  factory _$LoginResponseServiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseServiceImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? address;
  @override
  final String phone;
  @override
  final int governorateId;
  @override
  final int cityId;
  @override
  final int userId;
  @override
  final int serviceTypeId;
  @override
  final String? description;
  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  String toString() {
    return 'LoginResponseService(id: $id, name: $name, address: $address, phone: $phone, governorateId: $governorateId, cityId: $cityId, userId: $userId, serviceTypeId: $serviceTypeId, description: $description, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseServiceImpl &&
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
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseServiceImplCopyWith<_$LoginResponseServiceImpl>
      get copyWith =>
          __$$LoginResponseServiceImplCopyWithImpl<_$LoginResponseServiceImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseServiceImplToJson(
      this,
    );
  }
}

abstract class _LoginResponseService implements LoginResponseService {
  const factory _LoginResponseService(
      {required final int id,
      required final String name,
      required final String? address,
      required final String phone,
      required final int governorateId,
      required final int cityId,
      required final int userId,
      required final int serviceTypeId,
      required final String? description,
      required final List<String> images}) = _$LoginResponseServiceImpl;

  factory _LoginResponseService.fromJson(Map<String, dynamic> json) =
      _$LoginResponseServiceImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get address;
  @override
  String get phone;
  @override
  int get governorateId;
  @override
  int get cityId;
  @override
  int get userId;
  @override
  int get serviceTypeId;
  @override
  String? get description;
  @override
  List<String> get images;
  @override
  @JsonKey(ignore: true)
  _$$LoginResponseServiceImplCopyWith<_$LoginResponseServiceImpl>
      get copyWith => throw _privateConstructorUsedError;
}
