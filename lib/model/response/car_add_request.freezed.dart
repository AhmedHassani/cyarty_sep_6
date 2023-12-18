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

CarAddRequest _$CarAddRequestFromJson(Map<String, dynamic> json) {
  return _CarAddRequest.fromJson(json);
}

/// @nodoc
mixin _$CarAddRequest {
  String get type => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  CarDistanceUnit get per => throw _privateConstructorUsedError;
  int get serviceTypeId => throw _privateConstructorUsedError;
  CarPerUnit get unit => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;
  int get modelId => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  int get distanceValue => throw _privateConstructorUsedError;
  @JsonKey(name: "images[]")
  @FileMultipartFileConvertor()
  List<File> get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CarAddRequestCopyWith<CarAddRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CarAddRequestCopyWith<$Res> {
  factory $CarAddRequestCopyWith(
          CarAddRequest value, $Res Function(CarAddRequest) then) =
      _$CarAddRequestCopyWithImpl<$Res, CarAddRequest>;
  @useResult
  $Res call(
      {String type,
      String content,
      CarDistanceUnit per,
      int serviceTypeId,
      CarPerUnit unit,
      int price,
      int brandId,
      int modelId,
      int year,
      String color,
      int distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class _$CarAddRequestCopyWithImpl<$Res, $Val extends CarAddRequest>
    implements $CarAddRequestCopyWith<$Res> {
  _$CarAddRequestCopyWithImpl(this._value, this._then);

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
              as CarDistanceUnit,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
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
abstract class _$$CarAddRequestImplCopyWith<$Res>
    implements $CarAddRequestCopyWith<$Res> {
  factory _$$CarAddRequestImplCopyWith(
          _$CarAddRequestImpl value, $Res Function(_$CarAddRequestImpl) then) =
      __$$CarAddRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String content,
      CarDistanceUnit per,
      int serviceTypeId,
      CarPerUnit unit,
      int price,
      int brandId,
      int modelId,
      int year,
      String color,
      int distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      List<File> images});
}

/// @nodoc
class __$$CarAddRequestImplCopyWithImpl<$Res>
    extends _$CarAddRequestCopyWithImpl<$Res, _$CarAddRequestImpl>
    implements _$$CarAddRequestImplCopyWith<$Res> {
  __$$CarAddRequestImplCopyWithImpl(
      _$CarAddRequestImpl _value, $Res Function(_$CarAddRequestImpl) _then)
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
    Object? year = null,
    Object? color = null,
    Object? distanceValue = null,
    Object? images = null,
  }) {
    return _then(_$CarAddRequestImpl(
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
              as CarDistanceUnit,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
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
class _$CarAddRequestImpl implements _CarAddRequest {
  const _$CarAddRequestImpl(
      {required this.type,
      required this.content,
      required this.per,
      required this.serviceTypeId,
      required this.unit,
      required this.price,
      required this.brandId,
      required this.modelId,
      required this.year,
      required this.color,
      required this.distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images})
      : _images = images;

  factory _$CarAddRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CarAddRequestImplFromJson(json);

  @override
  final String type;
  @override
  final String content;
  @override
  final CarDistanceUnit per;
  @override
  final int serviceTypeId;
  @override
  final CarPerUnit unit;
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
  String toString() {
    return 'CarAddRequest(type: $type, content: $content, per: $per, serviceTypeId: $serviceTypeId, unit: $unit, price: $price, brandId: $brandId, modelId: $modelId, year: $year, color: $color, distanceValue: $distanceValue, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CarAddRequestImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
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
      content,
      per,
      serviceTypeId,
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
  _$$CarAddRequestImplCopyWith<_$CarAddRequestImpl> get copyWith =>
      __$$CarAddRequestImplCopyWithImpl<_$CarAddRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CarAddRequestImplToJson(
      this,
    );
  }
}

abstract class _CarAddRequest implements CarAddRequest {
  const factory _CarAddRequest(
      {required final String type,
      required final String content,
      required final CarDistanceUnit per,
      required final int serviceTypeId,
      required final CarPerUnit unit,
      required final int price,
      required final int brandId,
      required final int modelId,
      required final int year,
      required final String color,
      required final int distanceValue,
      @JsonKey(name: "images[]")
      @FileMultipartFileConvertor()
      required final List<File> images}) = _$CarAddRequestImpl;

  factory _CarAddRequest.fromJson(Map<String, dynamic> json) =
      _$CarAddRequestImpl.fromJson;

  @override
  String get type;
  @override
  String get content;
  @override
  CarDistanceUnit get per;
  @override
  int get serviceTypeId;
  @override
  CarPerUnit get unit;
  @override
  int get price;
  @override
  int get brandId;
  @override
  int get modelId;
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
  _$$CarAddRequestImplCopyWith<_$CarAddRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
