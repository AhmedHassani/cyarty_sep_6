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

CarPostAddRequest _$CarPostAddRequestFromJson(Map<String, dynamic> json) {
  switch (json['service_type_id']) {
    case '1':
      return CarForSalePostAddRequest.fromJson(json);
    case '2':
      return CarForRentalPostAddRequest.fromJson(json);
    case '3':
      return CarRoadAssistantPostAddRequest.fromJson(json);
    case '4':
      return CarSparePartsPostAddRequest.fromJson(json);
    case '5':
      return CarWorkshopsPostAddRequest.fromJson(json);

    default:
      throw CheckedFromJsonException(
          json,
          'service_type_id',
          'CarPostAddRequest',
          'Invalid union type "${json['service_type_id']}"!');
  }
}

/// @nodoc
mixin _$CarPostAddRequest {
  String get type => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  CarPerUnit get per => throw _privateConstructorUsedError;
  @JsonKey(name: "images[]")
  List<XFile> get images => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)
        forSale,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)
        forRental,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)
        roadAssistant,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)
        spareParts,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)
        workshops,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CarForSalePostAddRequest value) forSale,
    required TResult Function(CarForRentalPostAddRequest value) forRental,
    required TResult Function(CarRoadAssistantPostAddRequest value)
        roadAssistant,
    required TResult Function(CarSparePartsPostAddRequest value) spareParts,
    required TResult Function(CarWorkshopsPostAddRequest value) workshops,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CarForSalePostAddRequest value)? forSale,
    TResult? Function(CarForRentalPostAddRequest value)? forRental,
    TResult? Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult? Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult? Function(CarWorkshopsPostAddRequest value)? workshops,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CarForSalePostAddRequest value)? forSale,
    TResult Function(CarForRentalPostAddRequest value)? forRental,
    TResult Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult Function(CarWorkshopsPostAddRequest value)? workshops,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CarPostAddRequestCopyWith<CarPostAddRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarPostAddRequestCopyWith<$Res> {
  factory $CarPostAddRequestCopyWith(
          CarPostAddRequest value, $Res Function(CarPostAddRequest) then) =
      _$CarPostAddRequestCopyWithImpl<$Res, CarPostAddRequest>;
  @useResult
  $Res call(
      {String type,
      String phoneNumber,
      String? address,
      String content,
      CarPerUnit per,
      @JsonKey(name: "images[]") List<XFile> images});
}

/// @nodoc
class _$CarPostAddRequestCopyWithImpl<$Res, $Val extends CarPostAddRequest>
    implements $CarPostAddRequestCopyWith<$Res> {
  _$CarPostAddRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? content = null,
    Object? per = null,
    Object? images = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<XFile>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CarForSalePostAddRequestImplCopyWith<$Res>
    implements $CarPostAddRequestCopyWith<$Res> {
  factory _$$CarForSalePostAddRequestImplCopyWith(
          _$CarForSalePostAddRequestImpl value,
          $Res Function(_$CarForSalePostAddRequestImpl) then) =
      __$$CarForSalePostAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String phoneNumber,
      String? address,
      String content,
      CarPerUnit per,
      CarDistanceUnit unit,
      int price,
      int brandId,
      int modelId,
      int year,
      String color,
      int distanceValue,
      @JsonKey(name: "images[]") List<XFile> images});
}

/// @nodoc
class __$$CarForSalePostAddRequestImplCopyWithImpl<$Res>
    extends _$CarPostAddRequestCopyWithImpl<$Res,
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
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? content = null,
    Object? per = null,
    Object? unit = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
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
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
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
              as List<XFile>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarForSalePostAddRequestImpl
    with DiagnosticableTreeMixin
    implements CarForSalePostAddRequest {
  const _$CarForSalePostAddRequestImpl(
      {this.type = "supply",
      required this.phoneNumber,
      required this.address,
      required this.content,
      required this.per,
      required this.unit,
      required this.price,
      required this.brandId,
      required this.modelId,
      required this.year,
      required this.color,
      required this.distanceValue,
      @JsonKey(name: "images[]") required final List<XFile> images,
      final String? $type})
      : _images = images,
        $type = $type ?? '1';

  factory _$CarForSalePostAddRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CarForSalePostAddRequestImplFromJson(json);

  @override
  @JsonKey()
  final String type;
  @override
  final String phoneNumber;
  @override
  final String? address;
  @override
  final String content;
  @override
  final CarPerUnit per;
  @override
  final CarDistanceUnit unit;
  @override
  final int price;
  @override
  final int brandId;
  @override
  final int modelId;
  @override
  final int year;
  @override
  final String color;
  @override
  final int distanceValue;
  final List<XFile> _images;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @JsonKey(name: 'service_type_id')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarPostAddRequest.forSale(type: $type, phoneNumber: $phoneNumber, address: $address, content: $content, per: $per, unit: $unit, price: $price, brandId: $brandId, modelId: $modelId, year: $year, color: $color, distanceValue: $distanceValue, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarPostAddRequest.forSale'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('unit', unit))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('brandId', brandId))
      ..add(DiagnosticsProperty('modelId', modelId))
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
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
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
      phoneNumber,
      address,
      content,
      per,
      unit,
      price,
      brandId,
      modelId,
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
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)
        forSale,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)
        forRental,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)
        roadAssistant,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)
        spareParts,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)
        workshops,
  }) {
    return forSale(type, phoneNumber, address, content, per, unit, price,
        brandId, modelId, year, color, distanceValue, images);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
  }) {
    return forSale?.call(type, phoneNumber, address, content, per, unit, price,
        brandId, modelId, year, color, distanceValue, images);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
    required TResult orElse(),
  }) {
    if (forSale != null) {
      return forSale(type, phoneNumber, address, content, per, unit, price,
          brandId, modelId, year, color, distanceValue, images);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CarForSalePostAddRequest value) forSale,
    required TResult Function(CarForRentalPostAddRequest value) forRental,
    required TResult Function(CarRoadAssistantPostAddRequest value)
        roadAssistant,
    required TResult Function(CarSparePartsPostAddRequest value) spareParts,
    required TResult Function(CarWorkshopsPostAddRequest value) workshops,
  }) {
    return forSale(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CarForSalePostAddRequest value)? forSale,
    TResult? Function(CarForRentalPostAddRequest value)? forRental,
    TResult? Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult? Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult? Function(CarWorkshopsPostAddRequest value)? workshops,
  }) {
    return forSale?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CarForSalePostAddRequest value)? forSale,
    TResult Function(CarForRentalPostAddRequest value)? forRental,
    TResult Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult Function(CarWorkshopsPostAddRequest value)? workshops,
    required TResult orElse(),
  }) {
    if (forSale != null) {
      return forSale(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CarForSalePostAddRequestImplToJson(
      this,
    );
  }
}

abstract class CarForSalePostAddRequest implements CarPostAddRequest {
  const factory CarForSalePostAddRequest(
          {final String type,
          required final String phoneNumber,
          required final String? address,
          required final String content,
          required final CarPerUnit per,
          required final CarDistanceUnit unit,
          required final int price,
          required final int brandId,
          required final int modelId,
          required final int year,
          required final String color,
          required final int distanceValue,
          @JsonKey(name: "images[]") required final List<XFile> images}) =
      _$CarForSalePostAddRequestImpl;

  factory CarForSalePostAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarForSalePostAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  String get content;
  @override
  CarPerUnit get per;
  CarDistanceUnit get unit;
  int get price;
  int get brandId;
  int get modelId;
  int get year;
  String get color;
  int get distanceValue;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarForSalePostAddRequestImplCopyWith<_$CarForSalePostAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CarForRentalPostAddRequestImplCopyWith<$Res>
    implements $CarPostAddRequestCopyWith<$Res> {
  factory _$$CarForRentalPostAddRequestImplCopyWith(
          _$CarForRentalPostAddRequestImpl value,
          $Res Function(_$CarForRentalPostAddRequestImpl) then) =
      __$$CarForRentalPostAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String phoneNumber,
      String? address,
      String content,
      CarPerUnit per,
      int year,
      String color,
      int price,
      int brandId,
      int modelId,
      @JsonKey(name: "images[]") List<XFile> images});
}

/// @nodoc
class __$$CarForRentalPostAddRequestImplCopyWithImpl<$Res>
    extends _$CarPostAddRequestCopyWithImpl<$Res,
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
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? content = null,
    Object? per = null,
    Object? year = null,
    Object? color = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? images = null,
  }) {
    return _then(_$CarForRentalPostAddRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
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
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<XFile>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarForRentalPostAddRequestImpl
    with DiagnosticableTreeMixin
    implements CarForRentalPostAddRequest {
  const _$CarForRentalPostAddRequestImpl(
      {this.type = "supply",
      required this.phoneNumber,
      required this.address,
      required this.content,
      required this.per,
      required this.year,
      required this.color,
      required this.price,
      required this.brandId,
      required this.modelId,
      @JsonKey(name: "images[]") required final List<XFile> images,
      final String? $type})
      : _images = images,
        $type = $type ?? '2';

  factory _$CarForRentalPostAddRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CarForRentalPostAddRequestImplFromJson(json);

  @override
  @JsonKey()
  final String type;
  @override
  final String phoneNumber;
  @override
  final String? address;
  @override
  final String content;
  @override
  final CarPerUnit per;
  @override
  final int year;
  @override
  final String color;
  @override
  final int price;
  @override
  final int brandId;
  @override
  final int modelId;
  final List<XFile> _images;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @JsonKey(name: 'service_type_id')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarPostAddRequest.forRental(type: $type, phoneNumber: $phoneNumber, address: $address, content: $content, per: $per, year: $year, color: $color, price: $price, brandId: $brandId, modelId: $modelId, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarPostAddRequest.forRental'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('year', year))
      ..add(DiagnosticsProperty('color', color))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('brandId', brandId))
      ..add(DiagnosticsProperty('modelId', modelId))
      ..add(DiagnosticsProperty('images', images));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarForRentalPostAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      phoneNumber,
      address,
      content,
      per,
      year,
      color,
      price,
      brandId,
      modelId,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarForRentalPostAddRequestImplCopyWith<_$CarForRentalPostAddRequestImpl>
      get copyWith => __$$CarForRentalPostAddRequestImplCopyWithImpl<
          _$CarForRentalPostAddRequestImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)
        forSale,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)
        forRental,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)
        roadAssistant,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)
        spareParts,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)
        workshops,
  }) {
    return forRental(type, phoneNumber, address, content, per, year, color,
        price, brandId, modelId, images);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
  }) {
    return forRental?.call(type, phoneNumber, address, content, per, year,
        color, price, brandId, modelId, images);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
    required TResult orElse(),
  }) {
    if (forRental != null) {
      return forRental(type, phoneNumber, address, content, per, year, color,
          price, brandId, modelId, images);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CarForSalePostAddRequest value) forSale,
    required TResult Function(CarForRentalPostAddRequest value) forRental,
    required TResult Function(CarRoadAssistantPostAddRequest value)
        roadAssistant,
    required TResult Function(CarSparePartsPostAddRequest value) spareParts,
    required TResult Function(CarWorkshopsPostAddRequest value) workshops,
  }) {
    return forRental(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CarForSalePostAddRequest value)? forSale,
    TResult? Function(CarForRentalPostAddRequest value)? forRental,
    TResult? Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult? Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult? Function(CarWorkshopsPostAddRequest value)? workshops,
  }) {
    return forRental?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CarForSalePostAddRequest value)? forSale,
    TResult Function(CarForRentalPostAddRequest value)? forRental,
    TResult Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult Function(CarWorkshopsPostAddRequest value)? workshops,
    required TResult orElse(),
  }) {
    if (forRental != null) {
      return forRental(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CarForRentalPostAddRequestImplToJson(
      this,
    );
  }
}

abstract class CarForRentalPostAddRequest implements CarPostAddRequest {
  const factory CarForRentalPostAddRequest(
          {final String type,
          required final String phoneNumber,
          required final String? address,
          required final String content,
          required final CarPerUnit per,
          required final int year,
          required final String color,
          required final int price,
          required final int brandId,
          required final int modelId,
          @JsonKey(name: "images[]") required final List<XFile> images}) =
      _$CarForRentalPostAddRequestImpl;

  factory CarForRentalPostAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarForRentalPostAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  String get content;
  @override
  CarPerUnit get per;
  int get year;
  String get color;
  int get price;
  int get brandId;
  int get modelId;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarForRentalPostAddRequestImplCopyWith<_$CarForRentalPostAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CarRoadAssistantPostAddRequestImplCopyWith<$Res>
    implements $CarPostAddRequestCopyWith<$Res> {
  factory _$$CarRoadAssistantPostAddRequestImplCopyWith(
          _$CarRoadAssistantPostAddRequestImpl value,
          $Res Function(_$CarRoadAssistantPostAddRequestImpl) then) =
      __$$CarRoadAssistantPostAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String phoneNumber,
      String? address,
      String content,
      CarPerUnit per,
      int price,
      @JsonKey(name: "images[]") List<XFile> images});
}

/// @nodoc
class __$$CarRoadAssistantPostAddRequestImplCopyWithImpl<$Res>
    extends _$CarPostAddRequestCopyWithImpl<$Res,
        _$CarRoadAssistantPostAddRequestImpl>
    implements _$$CarRoadAssistantPostAddRequestImplCopyWith<$Res> {
  __$$CarRoadAssistantPostAddRequestImplCopyWithImpl(
      _$CarRoadAssistantPostAddRequestImpl _value,
      $Res Function(_$CarRoadAssistantPostAddRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? content = null,
    Object? per = null,
    Object? price = null,
    Object? images = null,
  }) {
    return _then(_$CarRoadAssistantPostAddRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<XFile>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarRoadAssistantPostAddRequestImpl
    with DiagnosticableTreeMixin
    implements CarRoadAssistantPostAddRequest {
  const _$CarRoadAssistantPostAddRequestImpl(
      {this.type = "supply",
      required this.phoneNumber,
      required this.address,
      required this.content,
      required this.per,
      required this.price,
      @JsonKey(name: "images[]") required final List<XFile> images,
      final String? $type})
      : _images = images,
        $type = $type ?? '3';

  factory _$CarRoadAssistantPostAddRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CarRoadAssistantPostAddRequestImplFromJson(json);

  @override
  @JsonKey()
  final String type;
  @override
  final String phoneNumber;
  @override
  final String? address;
  @override
  final String content;
  @override
  final CarPerUnit per;
  @override
  final int price;
  final List<XFile> _images;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @JsonKey(name: 'service_type_id')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarPostAddRequest.roadAssistant(type: $type, phoneNumber: $phoneNumber, address: $address, content: $content, per: $per, price: $price, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarPostAddRequest.roadAssistant'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('images', images));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarRoadAssistantPostAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.price, price) || other.price == price) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, phoneNumber, address,
      content, per, price, const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarRoadAssistantPostAddRequestImplCopyWith<
          _$CarRoadAssistantPostAddRequestImpl>
      get copyWith => __$$CarRoadAssistantPostAddRequestImplCopyWithImpl<
          _$CarRoadAssistantPostAddRequestImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)
        forSale,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)
        forRental,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)
        roadAssistant,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)
        spareParts,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)
        workshops,
  }) {
    return roadAssistant(
        type, phoneNumber, address, content, per, price, images);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
  }) {
    return roadAssistant?.call(
        type, phoneNumber, address, content, per, price, images);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
    required TResult orElse(),
  }) {
    if (roadAssistant != null) {
      return roadAssistant(
          type, phoneNumber, address, content, per, price, images);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CarForSalePostAddRequest value) forSale,
    required TResult Function(CarForRentalPostAddRequest value) forRental,
    required TResult Function(CarRoadAssistantPostAddRequest value)
        roadAssistant,
    required TResult Function(CarSparePartsPostAddRequest value) spareParts,
    required TResult Function(CarWorkshopsPostAddRequest value) workshops,
  }) {
    return roadAssistant(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CarForSalePostAddRequest value)? forSale,
    TResult? Function(CarForRentalPostAddRequest value)? forRental,
    TResult? Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult? Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult? Function(CarWorkshopsPostAddRequest value)? workshops,
  }) {
    return roadAssistant?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CarForSalePostAddRequest value)? forSale,
    TResult Function(CarForRentalPostAddRequest value)? forRental,
    TResult Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult Function(CarWorkshopsPostAddRequest value)? workshops,
    required TResult orElse(),
  }) {
    if (roadAssistant != null) {
      return roadAssistant(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CarRoadAssistantPostAddRequestImplToJson(
      this,
    );
  }
}

abstract class CarRoadAssistantPostAddRequest implements CarPostAddRequest {
  const factory CarRoadAssistantPostAddRequest(
          {final String type,
          required final String phoneNumber,
          required final String? address,
          required final String content,
          required final CarPerUnit per,
          required final int price,
          @JsonKey(name: "images[]") required final List<XFile> images}) =
      _$CarRoadAssistantPostAddRequestImpl;

  factory CarRoadAssistantPostAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarRoadAssistantPostAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  String get content;
  @override
  CarPerUnit get per;
  int get price;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarRoadAssistantPostAddRequestImplCopyWith<
          _$CarRoadAssistantPostAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CarSparePartsPostAddRequestImplCopyWith<$Res>
    implements $CarPostAddRequestCopyWith<$Res> {
  factory _$$CarSparePartsPostAddRequestImplCopyWith(
          _$CarSparePartsPostAddRequestImpl value,
          $Res Function(_$CarSparePartsPostAddRequestImpl) then) =
      __$$CarSparePartsPostAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String phoneNumber,
      String? address,
      String content,
      CarPerUnit per,
      int price,
      int brandId,
      int modelId,
      int fromYear,
      int toYear,
      SparePartsType status,
      @JsonKey(name: "images[]") List<XFile> images});
}

/// @nodoc
class __$$CarSparePartsPostAddRequestImplCopyWithImpl<$Res>
    extends _$CarPostAddRequestCopyWithImpl<$Res,
        _$CarSparePartsPostAddRequestImpl>
    implements _$$CarSparePartsPostAddRequestImplCopyWith<$Res> {
  __$$CarSparePartsPostAddRequestImplCopyWithImpl(
      _$CarSparePartsPostAddRequestImpl _value,
      $Res Function(_$CarSparePartsPostAddRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? content = null,
    Object? per = null,
    Object? price = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? fromYear = null,
    Object? toYear = null,
    Object? status = null,
    Object? images = null,
  }) {
    return _then(_$CarSparePartsPostAddRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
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
              as List<XFile>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarSparePartsPostAddRequestImpl
    with DiagnosticableTreeMixin
    implements CarSparePartsPostAddRequest {
  const _$CarSparePartsPostAddRequestImpl(
      {this.type = "supply",
      required this.phoneNumber,
      required this.address,
      required this.content,
      required this.per,
      required this.price,
      required this.brandId,
      required this.modelId,
      required this.fromYear,
      required this.toYear,
      required this.status,
      @JsonKey(name: "images[]") required final List<XFile> images,
      final String? $type})
      : _images = images,
        $type = $type ?? '4';

  factory _$CarSparePartsPostAddRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CarSparePartsPostAddRequestImplFromJson(json);

  @override
  @JsonKey()
  final String type;
  @override
  final String phoneNumber;
  @override
  final String? address;
  @override
  final String content;
  @override
  final CarPerUnit per;
  @override
  final int price;
  @override
  final int brandId;
  @override
  final int modelId;
  @override
  final int fromYear;
  @override
  final int toYear;
  @override
  final SparePartsType status;
  final List<XFile> _images;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @JsonKey(name: 'service_type_id')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarPostAddRequest.spareParts(type: $type, phoneNumber: $phoneNumber, address: $address, content: $content, per: $per, price: $price, brandId: $brandId, modelId: $modelId, fromYear: $fromYear, toYear: $toYear, status: $status, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarPostAddRequest.spareParts'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('brandId', brandId))
      ..add(DiagnosticsProperty('modelId', modelId))
      ..add(DiagnosticsProperty('fromYear', fromYear))
      ..add(DiagnosticsProperty('toYear', toYear))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('images', images));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarSparePartsPostAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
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
      phoneNumber,
      address,
      content,
      per,
      price,
      brandId,
      modelId,
      fromYear,
      toYear,
      status,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarSparePartsPostAddRequestImplCopyWith<_$CarSparePartsPostAddRequestImpl>
      get copyWith => __$$CarSparePartsPostAddRequestImplCopyWithImpl<
          _$CarSparePartsPostAddRequestImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)
        forSale,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)
        forRental,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)
        roadAssistant,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)
        spareParts,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)
        workshops,
  }) {
    return spareParts(type, phoneNumber, address, content, per, price, brandId,
        modelId, fromYear, toYear, status, images);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
  }) {
    return spareParts?.call(type, phoneNumber, address, content, per, price,
        brandId, modelId, fromYear, toYear, status, images);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
    required TResult orElse(),
  }) {
    if (spareParts != null) {
      return spareParts(type, phoneNumber, address, content, per, price,
          brandId, modelId, fromYear, toYear, status, images);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CarForSalePostAddRequest value) forSale,
    required TResult Function(CarForRentalPostAddRequest value) forRental,
    required TResult Function(CarRoadAssistantPostAddRequest value)
        roadAssistant,
    required TResult Function(CarSparePartsPostAddRequest value) spareParts,
    required TResult Function(CarWorkshopsPostAddRequest value) workshops,
  }) {
    return spareParts(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CarForSalePostAddRequest value)? forSale,
    TResult? Function(CarForRentalPostAddRequest value)? forRental,
    TResult? Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult? Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult? Function(CarWorkshopsPostAddRequest value)? workshops,
  }) {
    return spareParts?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CarForSalePostAddRequest value)? forSale,
    TResult Function(CarForRentalPostAddRequest value)? forRental,
    TResult Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult Function(CarWorkshopsPostAddRequest value)? workshops,
    required TResult orElse(),
  }) {
    if (spareParts != null) {
      return spareParts(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CarSparePartsPostAddRequestImplToJson(
      this,
    );
  }
}

abstract class CarSparePartsPostAddRequest implements CarPostAddRequest {
  const factory CarSparePartsPostAddRequest(
          {final String type,
          required final String phoneNumber,
          required final String? address,
          required final String content,
          required final CarPerUnit per,
          required final int price,
          required final int brandId,
          required final int modelId,
          required final int fromYear,
          required final int toYear,
          required final SparePartsType status,
          @JsonKey(name: "images[]") required final List<XFile> images}) =
      _$CarSparePartsPostAddRequestImpl;

  factory CarSparePartsPostAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarSparePartsPostAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  String get content;
  @override
  CarPerUnit get per;
  int get price;
  int get brandId;
  int get modelId;
  int get fromYear;
  int get toYear;
  SparePartsType get status;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarSparePartsPostAddRequestImplCopyWith<_$CarSparePartsPostAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CarWorkshopsPostAddRequestImplCopyWith<$Res>
    implements $CarPostAddRequestCopyWith<$Res> {
  factory _$$CarWorkshopsPostAddRequestImplCopyWith(
          _$CarWorkshopsPostAddRequestImpl value,
          $Res Function(_$CarWorkshopsPostAddRequestImpl) then) =
      __$$CarWorkshopsPostAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String phoneNumber,
      String? address,
      String content,
      CarPerUnit per,
      @JsonKey(name: "images[]") List<XFile> images});
}

/// @nodoc
class __$$CarWorkshopsPostAddRequestImplCopyWithImpl<$Res>
    extends _$CarPostAddRequestCopyWithImpl<$Res,
        _$CarWorkshopsPostAddRequestImpl>
    implements _$$CarWorkshopsPostAddRequestImplCopyWith<$Res> {
  __$$CarWorkshopsPostAddRequestImplCopyWithImpl(
      _$CarWorkshopsPostAddRequestImpl _value,
      $Res Function(_$CarWorkshopsPostAddRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? phoneNumber = null,
    Object? address = freezed,
    Object? content = null,
    Object? per = null,
    Object? images = null,
  }) {
    return _then(_$CarWorkshopsPostAddRequestImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<XFile>,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$CarWorkshopsPostAddRequestImpl
    with DiagnosticableTreeMixin
    implements CarWorkshopsPostAddRequest {
  const _$CarWorkshopsPostAddRequestImpl(
      {this.type = "supply",
      required this.phoneNumber,
      required this.address,
      required this.content,
      required this.per,
      @JsonKey(name: "images[]") required final List<XFile> images,
      final String? $type})
      : _images = images,
        $type = $type ?? '5';

  factory _$CarWorkshopsPostAddRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CarWorkshopsPostAddRequestImplFromJson(json);

  @override
  @JsonKey()
  final String type;
  @override
  final String phoneNumber;
  @override
  final String? address;
  @override
  final String content;
  @override
  final CarPerUnit per;
  final List<XFile> _images;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @JsonKey(name: 'service_type_id')
  final String $type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CarPostAddRequest.workshops(type: $type, phoneNumber: $phoneNumber, address: $address, content: $content, per: $per, images: $images)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CarPostAddRequest.workshops'))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('phoneNumber', phoneNumber))
      ..add(DiagnosticsProperty('address', address))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('per', per))
      ..add(DiagnosticsProperty('images', images));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarWorkshopsPostAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, phoneNumber, address,
      content, per, const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CarWorkshopsPostAddRequestImplCopyWith<_$CarWorkshopsPostAddRequestImpl>
      get copyWith => __$$CarWorkshopsPostAddRequestImplCopyWithImpl<
          _$CarWorkshopsPostAddRequestImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)
        forSale,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)
        forRental,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)
        roadAssistant,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)
        spareParts,
    required TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)
        workshops,
  }) {
    return workshops(type, phoneNumber, address, content, per, images);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult? Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
  }) {
    return workshops?.call(type, phoneNumber, address, content, per, images);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            CarDistanceUnit unit,
            int price,
            int brandId,
            int modelId,
            int year,
            String color,
            int distanceValue,
            @JsonKey(name: "images[]") List<XFile> images)?
        forSale,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int year,
            String color,
            int price,
            int brandId,
            int modelId,
            @JsonKey(name: "images[]") List<XFile> images)?
        forRental,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            @JsonKey(name: "images[]") List<XFile> images)?
        roadAssistant,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            int price,
            int brandId,
            int modelId,
            int fromYear,
            int toYear,
            SparePartsType status,
            @JsonKey(name: "images[]") List<XFile> images)?
        spareParts,
    TResult Function(
            String type,
            String phoneNumber,
            String? address,
            String content,
            CarPerUnit per,
            @JsonKey(name: "images[]") List<XFile> images)?
        workshops,
    required TResult orElse(),
  }) {
    if (workshops != null) {
      return workshops(type, phoneNumber, address, content, per, images);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CarForSalePostAddRequest value) forSale,
    required TResult Function(CarForRentalPostAddRequest value) forRental,
    required TResult Function(CarRoadAssistantPostAddRequest value)
        roadAssistant,
    required TResult Function(CarSparePartsPostAddRequest value) spareParts,
    required TResult Function(CarWorkshopsPostAddRequest value) workshops,
  }) {
    return workshops(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CarForSalePostAddRequest value)? forSale,
    TResult? Function(CarForRentalPostAddRequest value)? forRental,
    TResult? Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult? Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult? Function(CarWorkshopsPostAddRequest value)? workshops,
  }) {
    return workshops?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CarForSalePostAddRequest value)? forSale,
    TResult Function(CarForRentalPostAddRequest value)? forRental,
    TResult Function(CarRoadAssistantPostAddRequest value)? roadAssistant,
    TResult Function(CarSparePartsPostAddRequest value)? spareParts,
    TResult Function(CarWorkshopsPostAddRequest value)? workshops,
    required TResult orElse(),
  }) {
    if (workshops != null) {
      return workshops(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CarWorkshopsPostAddRequestImplToJson(
      this,
    );
  }
}

abstract class CarWorkshopsPostAddRequest implements CarPostAddRequest {
  const factory CarWorkshopsPostAddRequest(
          {final String type,
          required final String phoneNumber,
          required final String? address,
          required final String content,
          required final CarPerUnit per,
          @JsonKey(name: "images[]") required final List<XFile> images}) =
      _$CarWorkshopsPostAddRequestImpl;

  factory CarWorkshopsPostAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarWorkshopsPostAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get phoneNumber;
  @override
  String? get address;
  @override
  String get content;
  @override
  CarPerUnit get per;
  @override
  @JsonKey(name: "images[]")
  List<XFile> get images;
  @override
  @JsonKey(ignore: true)
  _$$CarWorkshopsPostAddRequestImplCopyWith<_$CarWorkshopsPostAddRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
