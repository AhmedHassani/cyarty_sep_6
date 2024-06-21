// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_profile_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UpdateProfileResponse _$UpdateProfileResponseFromJson(
    Map<String, dynamic> json) {
  return _UpdateProfileResponse.fromJson(json);
}

/// @nodoc
mixin _$UpdateProfileResponse {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  UserType get userType => throw _privateConstructorUsedError;
  LoginResponseServiceType? get serviceType =>
      throw _privateConstructorUsedError;
  LoginResponseService? get service => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateProfileResponseCopyWith<UpdateProfileResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateProfileResponseCopyWith<$Res> {
  factory $UpdateProfileResponseCopyWith(UpdateProfileResponse value,
          $Res Function(UpdateProfileResponse) then) =
      _$UpdateProfileResponseCopyWithImpl<$Res, UpdateProfileResponse>;
  @useResult
  $Res call(
      {int id,
      String name,
      String? email,
      String phone,
      UserType userType,
      LoginResponseServiceType? serviceType,
      LoginResponseService? service});

  $LoginResponseServiceTypeCopyWith<$Res>? get serviceType;
  $LoginResponseServiceCopyWith<$Res>? get service;
}

/// @nodoc
class _$UpdateProfileResponseCopyWithImpl<$Res,
        $Val extends UpdateProfileResponse>
    implements $UpdateProfileResponseCopyWith<$Res> {
  _$UpdateProfileResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = freezed,
    Object? phone = null,
    Object? userType = null,
    Object? serviceType = freezed,
    Object? service = freezed,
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
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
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
abstract class _$$UpdateProfileResponseImplCopyWith<$Res>
    implements $UpdateProfileResponseCopyWith<$Res> {
  factory _$$UpdateProfileResponseImplCopyWith(
          _$UpdateProfileResponseImpl value,
          $Res Function(_$UpdateProfileResponseImpl) then) =
      __$$UpdateProfileResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String? email,
      String phone,
      UserType userType,
      LoginResponseServiceType? serviceType,
      LoginResponseService? service});

  @override
  $LoginResponseServiceTypeCopyWith<$Res>? get serviceType;
  @override
  $LoginResponseServiceCopyWith<$Res>? get service;
}

/// @nodoc
class __$$UpdateProfileResponseImplCopyWithImpl<$Res>
    extends _$UpdateProfileResponseCopyWithImpl<$Res,
        _$UpdateProfileResponseImpl>
    implements _$$UpdateProfileResponseImplCopyWith<$Res> {
  __$$UpdateProfileResponseImplCopyWithImpl(_$UpdateProfileResponseImpl _value,
      $Res Function(_$UpdateProfileResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = freezed,
    Object? phone = null,
    Object? userType = null,
    Object? serviceType = freezed,
    Object? service = freezed,
  }) {
    return _then(_$UpdateProfileResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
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
class _$UpdateProfileResponseImpl
    with DiagnosticableTreeMixin
    implements _UpdateProfileResponse {
  const _$UpdateProfileResponseImpl(
      {required this.id,
      required this.name,
      required this.email,
      required this.phone,
      required this.userType,
      required this.serviceType,
      required this.service});

  factory _$UpdateProfileResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateProfileResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? email;
  @override
  final String phone;
  @override
  final UserType userType;
  @override
  final LoginResponseServiceType? serviceType;
  @override
  final LoginResponseService? service;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UpdateProfileResponse(id: $id, name: $name, email: $email, phone: $phone, userType: $userType, serviceType: $serviceType, service: $service)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'UpdateProfileResponse'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('email', email))
      ..add(DiagnosticsProperty('phone', phone))
      ..add(DiagnosticsProperty('userType', userType))
      ..add(DiagnosticsProperty('serviceType', serviceType))
      ..add(DiagnosticsProperty('service', service));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateProfileResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.service, service) || other.service == service));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, email, phone, userType, serviceType, service);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateProfileResponseImplCopyWith<_$UpdateProfileResponseImpl>
      get copyWith => __$$UpdateProfileResponseImplCopyWithImpl<
          _$UpdateProfileResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateProfileResponseImplToJson(
      this,
    );
  }
}

abstract class _UpdateProfileResponse implements UpdateProfileResponse {
  const factory _UpdateProfileResponse(
          {required final int id,
          required final String name,
          required final String? email,
          required final String phone,
          required final UserType userType,
          required final LoginResponseServiceType? serviceType,
          required final LoginResponseService? service}) =
      _$UpdateProfileResponseImpl;

  factory _UpdateProfileResponse.fromJson(Map<String, dynamic> json) =
      _$UpdateProfileResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get email;
  @override
  String get phone;
  @override
  UserType get userType;
  @override
  LoginResponseServiceType? get serviceType;
  @override
  LoginResponseService? get service;
  @override
  @JsonKey(ignore: true)
  _$$UpdateProfileResponseImplCopyWith<_$UpdateProfileResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
