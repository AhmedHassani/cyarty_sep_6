// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_update_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

ProfileUpdateRequest _$ProfileUpdateRequestFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'vendor':
      return _ProfileUpdateRequestVendor.fromJson(json);
    case 'customer':
      return _ProfileUpdateRequestCustomer.fromJson(json);

    default:
      throw CheckedFromJsonException(
          json,
          'runtimeType',
          'ProfileUpdateRequest',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$ProfileUpdateRequest {
  String get name => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)
        vendor,
    required TResult Function(String name) customer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)?
        vendor,
    TResult? Function(String name)? customer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)?
        vendor,
    TResult Function(String name)? customer,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ProfileUpdateRequestVendor value) vendor,
    required TResult Function(_ProfileUpdateRequestCustomer value) customer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ProfileUpdateRequestVendor value)? vendor,
    TResult? Function(_ProfileUpdateRequestCustomer value)? customer,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ProfileUpdateRequestVendor value)? vendor,
    TResult Function(_ProfileUpdateRequestCustomer value)? customer,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileUpdateRequestCopyWith<ProfileUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileUpdateRequestCopyWith<$Res> {
  factory $ProfileUpdateRequestCopyWith(ProfileUpdateRequest value,
          $Res Function(ProfileUpdateRequest) then) =
      _$ProfileUpdateRequestCopyWithImpl<$Res, ProfileUpdateRequest>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$ProfileUpdateRequestCopyWithImpl<$Res,
        $Val extends ProfileUpdateRequest>
    implements $ProfileUpdateRequestCopyWith<$Res> {
  _$ProfileUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileUpdateRequestVendorImplCopyWith<$Res>
    implements $ProfileUpdateRequestCopyWith<$Res> {
  factory _$$ProfileUpdateRequestVendorImplCopyWith(
          _$ProfileUpdateRequestVendorImpl value,
          $Res Function(_$ProfileUpdateRequestVendorImpl) then) =
      __$$ProfileUpdateRequestVendorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String serviceName,
      int serviceGovernorateId,
      int serviceCityId,
      int serviceTypeId,
      String serviceAddress,
      String serviceDescription,
      String servicePhone,
      @JsonKey(name: "serviceImages[]") List<XFile> serviceImages});
}

/// @nodoc
class __$$ProfileUpdateRequestVendorImplCopyWithImpl<$Res>
    extends _$ProfileUpdateRequestCopyWithImpl<$Res,
        _$ProfileUpdateRequestVendorImpl>
    implements _$$ProfileUpdateRequestVendorImplCopyWith<$Res> {
  __$$ProfileUpdateRequestVendorImplCopyWithImpl(
      _$ProfileUpdateRequestVendorImpl _value,
      $Res Function(_$ProfileUpdateRequestVendorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? serviceName = null,
    Object? serviceGovernorateId = null,
    Object? serviceCityId = null,
    Object? serviceTypeId = null,
    Object? serviceAddress = null,
    Object? serviceDescription = null,
    Object? servicePhone = null,
    Object? serviceImages = null,
  }) {
    return _then(_$ProfileUpdateRequestVendorImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      serviceName: null == serviceName
          ? _value.serviceName
          : serviceName // ignore: cast_nullable_to_non_nullable
              as String,
      serviceGovernorateId: null == serviceGovernorateId
          ? _value.serviceGovernorateId
          : serviceGovernorateId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceCityId: null == serviceCityId
          ? _value.serviceCityId
          : serviceCityId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceAddress: null == serviceAddress
          ? _value.serviceAddress
          : serviceAddress // ignore: cast_nullable_to_non_nullable
              as String,
      serviceDescription: null == serviceDescription
          ? _value.serviceDescription
          : serviceDescription // ignore: cast_nullable_to_non_nullable
              as String,
      servicePhone: null == servicePhone
          ? _value.servicePhone
          : servicePhone // ignore: cast_nullable_to_non_nullable
              as String,
      serviceImages: null == serviceImages
          ? _value._serviceImages
          : serviceImages // ignore: cast_nullable_to_non_nullable
              as List<XFile>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ProfileUpdateRequestVendorImpl implements _ProfileUpdateRequestVendor {
  const _$ProfileUpdateRequestVendorImpl(
      {required this.name,
      required this.serviceName,
      required this.serviceGovernorateId,
      required this.serviceCityId,
      required this.serviceTypeId,
      required this.serviceAddress,
      required this.serviceDescription,
      required this.servicePhone,
      @JsonKey(name: "serviceImages[]")
      required final List<XFile> serviceImages,
      final String? $type})
      : _serviceImages = serviceImages,
        $type = $type ?? 'vendor';

  factory _$ProfileUpdateRequestVendorImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ProfileUpdateRequestVendorImplFromJson(json);

  @override
  final String name;
  @override
  final String serviceName;
  @override
  final int serviceGovernorateId;
  @override
  final int serviceCityId;
  @override
  final int serviceTypeId;
  @override
  final String serviceAddress;
  @override
  final String serviceDescription;
  @override
  final String servicePhone;
  final List<XFile> _serviceImages;
  @override
  @JsonKey(name: "serviceImages[]")
  List<XFile> get serviceImages {
    if (_serviceImages is EqualUnmodifiableListView) return _serviceImages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_serviceImages);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ProfileUpdateRequest.vendor(name: $name, serviceName: $serviceName, serviceGovernorateId: $serviceGovernorateId, serviceCityId: $serviceCityId, serviceTypeId: $serviceTypeId, serviceAddress: $serviceAddress, serviceDescription: $serviceDescription, servicePhone: $servicePhone, serviceImages: $serviceImages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileUpdateRequestVendorImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.serviceName, serviceName) ||
                other.serviceName == serviceName) &&
            (identical(other.serviceGovernorateId, serviceGovernorateId) ||
                other.serviceGovernorateId == serviceGovernorateId) &&
            (identical(other.serviceCityId, serviceCityId) ||
                other.serviceCityId == serviceCityId) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
            (identical(other.serviceAddress, serviceAddress) ||
                other.serviceAddress == serviceAddress) &&
            (identical(other.serviceDescription, serviceDescription) ||
                other.serviceDescription == serviceDescription) &&
            (identical(other.servicePhone, servicePhone) ||
                other.servicePhone == servicePhone) &&
            const DeepCollectionEquality()
                .equals(other._serviceImages, _serviceImages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      serviceName,
      serviceGovernorateId,
      serviceCityId,
      serviceTypeId,
      serviceAddress,
      serviceDescription,
      servicePhone,
      const DeepCollectionEquality().hash(_serviceImages));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileUpdateRequestVendorImplCopyWith<_$ProfileUpdateRequestVendorImpl>
      get copyWith => __$$ProfileUpdateRequestVendorImplCopyWithImpl<
          _$ProfileUpdateRequestVendorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)
        vendor,
    required TResult Function(String name) customer,
  }) {
    return vendor(
        name,
        serviceName,
        serviceGovernorateId,
        serviceCityId,
        serviceTypeId,
        serviceAddress,
        serviceDescription,
        servicePhone,
        serviceImages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)?
        vendor,
    TResult? Function(String name)? customer,
  }) {
    return vendor?.call(
        name,
        serviceName,
        serviceGovernorateId,
        serviceCityId,
        serviceTypeId,
        serviceAddress,
        serviceDescription,
        servicePhone,
        serviceImages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)?
        vendor,
    TResult Function(String name)? customer,
    required TResult orElse(),
  }) {
    if (vendor != null) {
      return vendor(
          name,
          serviceName,
          serviceGovernorateId,
          serviceCityId,
          serviceTypeId,
          serviceAddress,
          serviceDescription,
          servicePhone,
          serviceImages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ProfileUpdateRequestVendor value) vendor,
    required TResult Function(_ProfileUpdateRequestCustomer value) customer,
  }) {
    return vendor(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ProfileUpdateRequestVendor value)? vendor,
    TResult? Function(_ProfileUpdateRequestCustomer value)? customer,
  }) {
    return vendor?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ProfileUpdateRequestVendor value)? vendor,
    TResult Function(_ProfileUpdateRequestCustomer value)? customer,
    required TResult orElse(),
  }) {
    if (vendor != null) {
      return vendor(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileUpdateRequestVendorImplToJson(
      this,
    );
  }
}

abstract class _ProfileUpdateRequestVendor implements ProfileUpdateRequest {
  const factory _ProfileUpdateRequestVendor(
          {required final String name,
          required final String serviceName,
          required final int serviceGovernorateId,
          required final int serviceCityId,
          required final int serviceTypeId,
          required final String serviceAddress,
          required final String serviceDescription,
          required final String servicePhone,
          @JsonKey(name: "serviceImages[]")
          required final List<XFile> serviceImages}) =
      _$ProfileUpdateRequestVendorImpl;

  factory _ProfileUpdateRequestVendor.fromJson(Map<String, dynamic> json) =
      _$ProfileUpdateRequestVendorImpl.fromJson;

  @override
  String get name;
  String get serviceName;
  int get serviceGovernorateId;
  int get serviceCityId;
  int get serviceTypeId;
  String get serviceAddress;
  String get serviceDescription;
  String get servicePhone;
  @JsonKey(name: "serviceImages[]")
  List<XFile> get serviceImages;
  @override
  @JsonKey(ignore: true)
  _$$ProfileUpdateRequestVendorImplCopyWith<_$ProfileUpdateRequestVendorImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProfileUpdateRequestCustomerImplCopyWith<$Res>
    implements $ProfileUpdateRequestCopyWith<$Res> {
  factory _$$ProfileUpdateRequestCustomerImplCopyWith(
          _$ProfileUpdateRequestCustomerImpl value,
          $Res Function(_$ProfileUpdateRequestCustomerImpl) then) =
      __$$ProfileUpdateRequestCustomerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$ProfileUpdateRequestCustomerImplCopyWithImpl<$Res>
    extends _$ProfileUpdateRequestCopyWithImpl<$Res,
        _$ProfileUpdateRequestCustomerImpl>
    implements _$$ProfileUpdateRequestCustomerImplCopyWith<$Res> {
  __$$ProfileUpdateRequestCustomerImplCopyWithImpl(
      _$ProfileUpdateRequestCustomerImpl _value,
      $Res Function(_$ProfileUpdateRequestCustomerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$ProfileUpdateRequestCustomerImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$ProfileUpdateRequestCustomerImpl
    implements _ProfileUpdateRequestCustomer {
  const _$ProfileUpdateRequestCustomerImpl(
      {required this.name, final String? $type})
      : $type = $type ?? 'customer';

  factory _$ProfileUpdateRequestCustomerImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ProfileUpdateRequestCustomerImplFromJson(json);

  @override
  final String name;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'ProfileUpdateRequest.customer(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileUpdateRequestCustomerImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileUpdateRequestCustomerImplCopyWith<
          _$ProfileUpdateRequestCustomerImpl>
      get copyWith => __$$ProfileUpdateRequestCustomerImplCopyWithImpl<
          _$ProfileUpdateRequestCustomerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)
        vendor,
    required TResult Function(String name) customer,
  }) {
    return customer(name);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)?
        vendor,
    TResult? Function(String name)? customer,
  }) {
    return customer?.call(name);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String name,
            String serviceName,
            int serviceGovernorateId,
            int serviceCityId,
            int serviceTypeId,
            String serviceAddress,
            String serviceDescription,
            String servicePhone,
            @JsonKey(name: "serviceImages[]") List<XFile> serviceImages)?
        vendor,
    TResult Function(String name)? customer,
    required TResult orElse(),
  }) {
    if (customer != null) {
      return customer(name);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ProfileUpdateRequestVendor value) vendor,
    required TResult Function(_ProfileUpdateRequestCustomer value) customer,
  }) {
    return customer(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ProfileUpdateRequestVendor value)? vendor,
    TResult? Function(_ProfileUpdateRequestCustomer value)? customer,
  }) {
    return customer?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ProfileUpdateRequestVendor value)? vendor,
    TResult Function(_ProfileUpdateRequestCustomer value)? customer,
    required TResult orElse(),
  }) {
    if (customer != null) {
      return customer(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileUpdateRequestCustomerImplToJson(
      this,
    );
  }
}

abstract class _ProfileUpdateRequestCustomer implements ProfileUpdateRequest {
  const factory _ProfileUpdateRequestCustomer({required final String name}) =
      _$ProfileUpdateRequestCustomerImpl;

  factory _ProfileUpdateRequestCustomer.fromJson(Map<String, dynamic> json) =
      _$ProfileUpdateRequestCustomerImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$ProfileUpdateRequestCustomerImplCopyWith<
          _$ProfileUpdateRequestCustomerImpl>
      get copyWith => throw _privateConstructorUsedError;
}
