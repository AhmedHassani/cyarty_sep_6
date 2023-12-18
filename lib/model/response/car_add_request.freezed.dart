// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'car_add_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

CarForSalePostAddRequest _$CarForSalePostAddRequestFromJson(
    Map<String, dynamic> json) {
  return _CarForSalePostAddRequest.fromJson(json);
}

/// @nodoc
mixin _$CarForSalePostAddRequest {
  String get type => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  CarPerUnit get per => throw _privateConstructorUsedError;
  CarServiceType get serviceTypeId => throw _privateConstructorUsedError;
  CarDistanceUnit get unit => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;
  int get modelId => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  int get distanceValue => throw _privateConstructorUsedError;
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CarForSalePostAddRequestCopyWith<CarForSalePostAddRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarForSalePostAddRequestCopyWith<$Res> {
  factory $CarForSalePostAddRequestCopyWith(CarForSalePostAddRequest value,
          $Res Function(CarForSalePostAddRequest) then) =
      _$CarForSalePostAddRequestCopyWithImpl<$Res, CarForSalePostAddRequest>;
  @useResult
  $Res call(
      {String type,
      String content,
      CarPerUnit per,
      CarServiceType serviceTypeId,
      CarDistanceUnit unit,
      int price,
      int brandId,
      int modelId,
      String phoneNumber,
      String? address,
      int year,
      String color,
      int distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class _$CarForSalePostAddRequestCopyWithImpl<$Res,
        $Val extends CarForSalePostAddRequest>
    implements $CarForSalePostAddRequestCopyWith<$Res> {
  _$CarForSalePostAddRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = null,
    Object? per = null,
    Object? serviceTypeId = null,
    Object? unit = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? year = null,
    Object? color = null,
    Object? distanceValue = null,
    Object? images = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as CarServiceType,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as CarDistanceUnit,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
      modelId: null == modelId
          ? _value.modelId
          : modelId // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      distanceValue: null == distanceValue
          ? _value.distanceValue
          : distanceValue // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<File>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CarForSalePostAddRequestImplCopyWith<$Res>
    implements $CarForSalePostAddRequestCopyWith<$Res> {
  factory _$$CarForSalePostAddRequestImplCopyWith(
          _$CarForSalePostAddRequestImpl value,
          $Res Function(_$CarForSalePostAddRequestImpl) then) =
      __$$CarForSalePostAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String content,
      CarPerUnit per,
      CarServiceType serviceTypeId,
      CarDistanceUnit unit,
      int price,
      int brandId,
      int modelId,
      String phoneNumber,
      String? address,
      int year,
      String color,
      int distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class __$$CarForSalePostAddRequestImplCopyWithImpl<$Res>
    extends _$CarForSalePostAddRequestCopyWithImpl<$Res,
        _$CarForSalePostAddRequestImpl>
    implements _$$CarForSalePostAddRequestImplCopyWith<$Res> {
  __$$CarForSalePostAddRequestImplCopyWithImpl(
      _$CarForSalePostAddRequestImpl _value,
      $Res Function(_$CarForSalePostAddRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = null,
    Object? per = null,
    Object? serviceTypeId = null,
    Object? unit = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? year = null,
    Object? color = null,
    Object? distanceValue = null,
    Object? images = null,
  }) {
    return _then(_$CarForSalePostAddRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as CarServiceType,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as CarDistanceUnit,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
      modelId: null == modelId
          ? _value.modelId
          : modelId // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      distanceValue: null == distanceValue
          ? _value.distanceValue
          : distanceValue // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<File>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarForSalePostAddRequestImpl
    with DiagnosticableTreeMixin
    implements _CarForSalePostAddRequest {
  const _$CarForSalePostAddRequestImpl(
      {required this.type,
      required this.content,
      required this.per,
      required this.serviceTypeId,
      required this.unit,
      required this.price,
      required this.brandId,
      required this.modelId,
      required this.phoneNumber,
      required this.address,
      required this.year,
      required this.color,
      required this.distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images})
      : _images = images;

  factory _$CarForSalePostAddRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CarForSalePostAddRequestImplFromJson(json);

  @override
  final String type;
  @override
  final String content;
  @override
  final CarPerUnit per;
  @override
  final CarServiceType serviceTypeId;
  @override
  final CarDistanceUnit unit;
  @override
  final int price;
  @override
  final int brandId;
  @override
  final int modelId;
  @override
  final String phoneNumber;
  @override
  final String? address;
  @override
  final int year;
  @override
  final String color;
  @override
  final int distanceValue;
  final List<File> _images;
  @override
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarForSalePostAddRequest(type: $type, content: $content, per: $per, serviceTypeId: $serviceTypeId, unit: $unit, price: $price, brandId: $brandId, modelId: $modelId, phoneNumber: $phoneNumber, address: $address, year: $year, color: $color, distanceValue: $distanceValue, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarForSalePostAddRequest'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('serviceTypeId', serviceTypeId))
      ..add(DiagnosticsProperty('unit', unit))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('brandId', brandId))
      ..add(DiagnosticsProperty('modelId', modelId))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('year', year))
      ..add(DiagnosticsProperty('color', color))
      ..add(DiagnosticsProperty('distanceValue', distanceValue))
      ..add(DiagnosticsProperty('images', images));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarForSalePostAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.distanceValue, distanceValue) ||
                other.distanceValue == distanceValue) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      content,
      per,
      serviceTypeId,
      unit,
      price,
      brandId,
      modelId,
      phoneNumber,
      address,
      year,
      color,
      distanceValue,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarForSalePostAddRequestImplCopyWith<_$CarForSalePostAddRequestImpl>
      get copyWith => __$$CarForSalePostAddRequestImplCopyWithImpl<
          _$CarForSalePostAddRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CarForSalePostAddRequestImplToJson(
      this,
    );
  }
}

abstract class _CarForSalePostAddRequest implements CarForSalePostAddRequest {
  const factory _CarForSalePostAddRequest(
      {required final String type,
      required final String content,
      required final CarPerUnit per,
      required final CarServiceType serviceTypeId,
      required final CarDistanceUnit unit,
      required final int price,
      required final int brandId,
      required final int modelId,
      required final String phoneNumber,
      required final String? address,
      required final int year,
      required final String color,
      required final int distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images}) = _$CarForSalePostAddRequestImpl;

  factory _CarForSalePostAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarForSalePostAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get content;
  @override
  CarPerUnit get per;
  @override
  CarServiceType get serviceTypeId;
  @override
  CarDistanceUnit get unit;
  @override
  int get price;
  @override
  int get brandId;
  @override
  int get modelId;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  int get year;
  @override
  String get color;
  @override
  int get distanceValue;
  @override
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarForSalePostAddRequestImplCopyWith<_$CarForSalePostAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CarForRentalPostAddRequest _$CarForRentalPostAddRequestFromJson(
    Map<String, dynamic> json) {
  return _CarForRentalPostAddRequest.fromJson(json);
}

/// @nodoc
mixin _$CarForRentalPostAddRequest {
  String get type => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  CarPerUnit get per => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  CarServiceType get serviceTypeId => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;
  int get modelId => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CarForRentalPostAddRequestCopyWith<CarForRentalPostAddRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarForRentalPostAddRequestCopyWith<$Res> {
  factory $CarForRentalPostAddRequestCopyWith(CarForRentalPostAddRequest value,
          $Res Function(CarForRentalPostAddRequest) then) =
      _$CarForRentalPostAddRequestCopyWithImpl<$Res,
          CarForRentalPostAddRequest>;
  @useResult
  $Res call(
      {String type,
      String content,
      CarPerUnit per,
      int year,
      String color,
      CarServiceType serviceTypeId,
      int price,
      int brandId,
      int modelId,
      String phoneNumber,
      String? address,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class _$CarForRentalPostAddRequestCopyWithImpl<$Res,
        $Val extends CarForRentalPostAddRequest>
    implements $CarForRentalPostAddRequestCopyWith<$Res> {
  _$CarForRentalPostAddRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = null,
    Object? per = null,
    Object? year = null,
    Object? color = null,
    Object? serviceTypeId = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? images = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as CarServiceType,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
      modelId: null == modelId
          ? _value.modelId
          : modelId // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<File>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CarForRentalPostAddRequestImplCopyWith<$Res>
    implements $CarForRentalPostAddRequestCopyWith<$Res> {
  factory _$$CarForRentalPostAddRequestImplCopyWith(
          _$CarForRentalPostAddRequestImpl value,
          $Res Function(_$CarForRentalPostAddRequestImpl) then) =
      __$$CarForRentalPostAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String content,
      CarPerUnit per,
      int year,
      String color,
      CarServiceType serviceTypeId,
      int price,
      int brandId,
      int modelId,
      String phoneNumber,
      String? address,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class __$$CarForRentalPostAddRequestImplCopyWithImpl<$Res>
    extends _$CarForRentalPostAddRequestCopyWithImpl<$Res,
        _$CarForRentalPostAddRequestImpl>
    implements _$$CarForRentalPostAddRequestImplCopyWith<$Res> {
  __$$CarForRentalPostAddRequestImplCopyWithImpl(
      _$CarForRentalPostAddRequestImpl _value,
      $Res Function(_$CarForRentalPostAddRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = null,
    Object? per = null,
    Object? year = null,
    Object? color = null,
    Object? serviceTypeId = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? images = null,
  }) {
    return _then(_$CarForRentalPostAddRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as CarServiceType,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
      modelId: null == modelId
          ? _value.modelId
          : modelId // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<File>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarForRentalPostAddRequestImpl
    with DiagnosticableTreeMixin
    implements _CarForRentalPostAddRequest {
  const _$CarForRentalPostAddRequestImpl(
      {required this.type,
      required this.content,
      required this.per,
      required this.year,
      required this.color,
      required this.serviceTypeId,
      required this.price,
      required this.brandId,
      required this.modelId,
      required this.phoneNumber,
      required this.address,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images})
      : _images = images;

  factory _$CarForRentalPostAddRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CarForRentalPostAddRequestImplFromJson(json);

  @override
  final String type;
  @override
  final String content;
  @override
  final CarPerUnit per;
  @override
  final int year;
  @override
  final String color;
  @override
  final CarServiceType serviceTypeId;
  @override
  final int price;
  @override
  final int brandId;
  @override
  final int modelId;
  @override
  final String phoneNumber;
  @override
  final String? address;
  final List<File> _images;
  @override
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarForRentalPostAddRequest(type: $type, content: $content, per: $per, year: $year, color: $color, serviceTypeId: $serviceTypeId, price: $price, brandId: $brandId, modelId: $modelId, phoneNumber: $phoneNumber, address: $address, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarForRentalPostAddRequest'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('year', year))
      ..add(DiagnosticsProperty('color', color))
      ..add(DiagnosticsProperty('serviceTypeId', serviceTypeId))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('brandId', brandId))
      ..add(DiagnosticsProperty('modelId', modelId))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('images', images));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarForRentalPostAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      content,
      per,
      year,
      color,
      serviceTypeId,
      price,
      brandId,
      modelId,
      phoneNumber,
      address,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarForRentalPostAddRequestImplCopyWith<_$CarForRentalPostAddRequestImpl>
      get copyWith => __$$CarForRentalPostAddRequestImplCopyWithImpl<
          _$CarForRentalPostAddRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CarForRentalPostAddRequestImplToJson(
      this,
    );
  }
}

abstract class _CarForRentalPostAddRequest
    implements CarForRentalPostAddRequest {
  const factory _CarForRentalPostAddRequest(
      {required final String type,
      required final String content,
      required final CarPerUnit per,
      required final int year,
      required final String color,
      required final CarServiceType serviceTypeId,
      required final int price,
      required final int brandId,
      required final int modelId,
      required final String phoneNumber,
      required final String? address,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images}) = _$CarForRentalPostAddRequestImpl;

  factory _CarForRentalPostAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarForRentalPostAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get content;
  @override
  CarPerUnit get per;
  @override
  int get year;
  @override
  String get color;
  @override
  CarServiceType get serviceTypeId;
  @override
  int get price;
  @override
  int get brandId;
  @override
  int get modelId;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarForRentalPostAddRequestImplCopyWith<_$CarForRentalPostAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CarSparePartsAddRequest _$CarSparePartsAddRequestFromJson(
    Map<String, dynamic> json) {
  return _CarSparePartsAddRequest.fromJson(json);
}

/// @nodoc
mixin _$CarSparePartsAddRequest {
  String get type => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  CarPerUnit get per => throw _privateConstructorUsedError;
  CarServiceType get serviceTypeId => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;
  int get modelId => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  int get fromYear => throw _privateConstructorUsedError;
  int get toYear => throw _privateConstructorUsedError;
  SparePartsType get status => throw _privateConstructorUsedError;
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CarSparePartsAddRequestCopyWith<CarSparePartsAddRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarSparePartsAddRequestCopyWith<$Res> {
  factory $CarSparePartsAddRequestCopyWith(CarSparePartsAddRequest value,
          $Res Function(CarSparePartsAddRequest) then) =
      _$CarSparePartsAddRequestCopyWithImpl<$Res, CarSparePartsAddRequest>;
  @useResult
  $Res call(
      {String type,
      String content,
      CarPerUnit per,
      CarServiceType serviceTypeId,
      int price,
      int brandId,
      int modelId,
      String phoneNumber,
      String? address,
      int fromYear,
      int toYear,
      SparePartsType status,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class _$CarSparePartsAddRequestCopyWithImpl<$Res,
        $Val extends CarSparePartsAddRequest>
    implements $CarSparePartsAddRequestCopyWith<$Res> {
  _$CarSparePartsAddRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = null,
    Object? per = null,
    Object? serviceTypeId = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? fromYear = null,
    Object? toYear = null,
    Object? status = null,
    Object? images = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as CarServiceType,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
      modelId: null == modelId
          ? _value.modelId
          : modelId // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      fromYear: null == fromYear
          ? _value.fromYear
          : fromYear // ignore: cast_nullable_to_non_nullable
              as int,
      toYear: null == toYear
          ? _value.toYear
          : toYear // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SparePartsType,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<File>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CarSparePartsAddRequestImplCopyWith<$Res>
    implements $CarSparePartsAddRequestCopyWith<$Res> {
  factory _$$CarSparePartsAddRequestImplCopyWith(
          _$CarSparePartsAddRequestImpl value,
          $Res Function(_$CarSparePartsAddRequestImpl) then) =
      __$$CarSparePartsAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String content,
      CarPerUnit per,
      CarServiceType serviceTypeId,
      int price,
      int brandId,
      int modelId,
      String phoneNumber,
      String? address,
      int fromYear,
      int toYear,
      SparePartsType status,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class __$$CarSparePartsAddRequestImplCopyWithImpl<$Res>
    extends _$CarSparePartsAddRequestCopyWithImpl<$Res,
        _$CarSparePartsAddRequestImpl>
    implements _$$CarSparePartsAddRequestImplCopyWith<$Res> {
  __$$CarSparePartsAddRequestImplCopyWithImpl(
      _$CarSparePartsAddRequestImpl _value,
      $Res Function(_$CarSparePartsAddRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? content = null,
    Object? per = null,
    Object? serviceTypeId = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? fromYear = null,
    Object? toYear = null,
    Object? status = null,
    Object? images = null,
  }) {
    return _then(_$CarSparePartsAddRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as CarServiceType,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      brandId: null == brandId
          ? _value.brandId
          : brandId // ignore: cast_nullable_to_non_nullable
              as int,
      modelId: null == modelId
          ? _value.modelId
          : modelId // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      fromYear: null == fromYear
          ? _value.fromYear
          : fromYear // ignore: cast_nullable_to_non_nullable
              as int,
      toYear: null == toYear
          ? _value.toYear
          : toYear // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SparePartsType,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<File>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarSparePartsAddRequestImpl
    with DiagnosticableTreeMixin
    implements _CarSparePartsAddRequest {
  const _$CarSparePartsAddRequestImpl(
      {required this.type,
      required this.content,
      required this.per,
      required this.serviceTypeId,
      required this.price,
      required this.brandId,
      required this.modelId,
      required this.phoneNumber,
      required this.address,
      required this.fromYear,
      required this.toYear,
      required this.status,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images})
      : _images = images;

  factory _$CarSparePartsAddRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CarSparePartsAddRequestImplFromJson(json);

  @override
  final String type;
  @override
  final String content;
  @override
  final CarPerUnit per;
  @override
  final CarServiceType serviceTypeId;
  @override
  final int price;
  @override
  final int brandId;
  @override
  final int modelId;
  @override
  final String phoneNumber;
  @override
  final String? address;
  @override
  final int fromYear;
  @override
  final int toYear;
  @override
  final SparePartsType status;
  final List<File> _images;
  @override
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarSparePartsAddRequest(type: $type, content: $content, per: $per, serviceTypeId: $serviceTypeId, price: $price, brandId: $brandId, modelId: $modelId, phoneNumber: $phoneNumber, address: $address, fromYear: $fromYear, toYear: $toYear, status: $status, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarSparePartsAddRequest'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('serviceTypeId', serviceTypeId))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('brandId', brandId))
      ..add(DiagnosticsProperty('modelId', modelId))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('fromYear', fromYear))
      ..add(DiagnosticsProperty('toYear', toYear))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('images', images));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarSparePartsAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.fromYear, fromYear) ||
                other.fromYear == fromYear) &&
            (identical(other.toYear, toYear) || other.toYear == toYear) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      content,
      per,
      serviceTypeId,
      price,
      brandId,
      modelId,
      phoneNumber,
      address,
      fromYear,
      toYear,
      status,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarSparePartsAddRequestImplCopyWith<_$CarSparePartsAddRequestImpl>
      get copyWith => __$$CarSparePartsAddRequestImplCopyWithImpl<
          _$CarSparePartsAddRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CarSparePartsAddRequestImplToJson(
      this,
    );
  }
}

abstract class _CarSparePartsAddRequest implements CarSparePartsAddRequest {
  const factory _CarSparePartsAddRequest(
      {required final String type,
      required final String content,
      required final CarPerUnit per,
      required final CarServiceType serviceTypeId,
      required final int price,
      required final int brandId,
      required final int modelId,
      required final String phoneNumber,
      required final String? address,
      required final int fromYear,
      required final int toYear,
      required final SparePartsType status,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images}) = _$CarSparePartsAddRequestImpl;

  factory _CarSparePartsAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarSparePartsAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get content;
  @override
  CarPerUnit get per;
  @override
  CarServiceType get serviceTypeId;
  @override
  int get price;
  @override
  int get brandId;
  @override
  int get modelId;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  int get fromYear;
  @override
  int get toYear;
  @override
  SparePartsType get status;
  @override
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarSparePartsAddRequestImplCopyWith<_$CarSparePartsAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
