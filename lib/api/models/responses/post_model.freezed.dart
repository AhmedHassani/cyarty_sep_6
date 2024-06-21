// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PostModel _$PostModelFromJson(Map<String, dynamic> json) {
  switch (json['model_to_load']) {
    case 'postCarForSale':
      return PostCarForSaleModel.fromJson(json);
    case 'postCarForRental':
      return PostCarForRentalModel.fromJson(json);
    case 'postSparePart':
      return PostSparePartModel.fromJson(json);

    default:
      return PostOtherModel.fromJson(json);
  }
}

/// @nodoc
mixin _$PostModel {
  int get id => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String get postedAgo => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<PostImageModel> get images => throw _privateConstructorUsedError;
  PostUserModel get user => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _priceFromJson)
  double? get price => throw _privateConstructorUsedError;
  CarPerUnit get per => throw _privateConstructorUsedError;
  PostServiceModel? get service => throw _privateConstructorUsedError;
  PostServiceTypeModel get serviceType => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forSale,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forRental,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        sparePart,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PostCarForSaleModel value) forSale,
    required TResult Function(PostCarForRentalModel value) forRental,
    required TResult Function(PostSparePartModel value) sparePart,
    required TResult Function(PostOtherModel value) other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PostCarForSaleModel value)? forSale,
    TResult? Function(PostCarForRentalModel value)? forRental,
    TResult? Function(PostSparePartModel value)? sparePart,
    TResult? Function(PostOtherModel value)? other,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PostCarForSaleModel value)? forSale,
    TResult Function(PostCarForRentalModel value)? forRental,
    TResult Function(PostSparePartModel value)? sparePart,
    TResult Function(PostOtherModel value)? other,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostModelCopyWith<PostModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostModelCopyWith<$Res> {
  factory $PostModelCopyWith(PostModel value, $Res Function(PostModel) then) =
      _$PostModelCopyWithImpl<$Res, PostModel>;
  @useResult
  $Res call(
      {int id,
      String? phoneNumber,
      String? address,
      String postedAgo,
      String content,
      List<PostImageModel> images,
      PostUserModel user,
      @JsonKey(fromJson: _priceFromJson) double? price,
      CarPerUnit per,
      PostServiceModel? service,
      PostServiceTypeModel serviceType});

  $PostUserModelCopyWith<$Res> get user;
  $PostServiceModelCopyWith<$Res>? get service;
  $PostServiceTypeModelCopyWith<$Res> get serviceType;
}

/// @nodoc
class _$PostModelCopyWithImpl<$Res, $Val extends PostModel>
    implements $PostModelCopyWith<$Res> {
  _$PostModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? postedAgo = null,
    Object? content = null,
    Object? images = null,
    Object? user = null,
    Object? price = freezed,
    Object? per = null,
    Object? service = freezed,
    Object? serviceType = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      postedAgo: null == postedAgo
          ? _value.postedAgo
          : postedAgo // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<PostImageModel>,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as PostUserModel,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as PostServiceModel?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as PostServiceTypeModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PostUserModelCopyWith<$Res> get user {
    return $PostUserModelCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PostServiceModelCopyWith<$Res>? get service {
    if (_value.service == null) {
      return null;
    }

    return $PostServiceModelCopyWith<$Res>(_value.service!, (value) {
      return _then(_value.copyWith(service: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PostServiceTypeModelCopyWith<$Res> get serviceType {
    return $PostServiceTypeModelCopyWith<$Res>(_value.serviceType, (value) {
      return _then(_value.copyWith(serviceType: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PostCarForSaleModelImplCopyWith<$Res>
    implements $PostModelCopyWith<$Res> {
  factory _$$PostCarForSaleModelImplCopyWith(_$PostCarForSaleModelImpl value,
          $Res Function(_$PostCarForSaleModelImpl) then) =
      __$$PostCarForSaleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? phoneNumber,
      String? address,
      String postedAgo,
      String content,
      List<PostImageModel> images,
      PostUserModel user,
      PostCarForSaleData postCarForSale,
      @JsonKey(fromJson: _priceFromJson) double? price,
      CarPerUnit per,
      PostServiceModel? service,
      PostServiceTypeModel serviceType});

  @override
  $PostUserModelCopyWith<$Res> get user;
  $PostCarForSaleDataCopyWith<$Res> get postCarForSale;
  @override
  $PostServiceModelCopyWith<$Res>? get service;
  @override
  $PostServiceTypeModelCopyWith<$Res> get serviceType;
}

/// @nodoc
class __$$PostCarForSaleModelImplCopyWithImpl<$Res>
    extends _$PostModelCopyWithImpl<$Res, _$PostCarForSaleModelImpl>
    implements _$$PostCarForSaleModelImplCopyWith<$Res> {
  __$$PostCarForSaleModelImplCopyWithImpl(_$PostCarForSaleModelImpl _value,
      $Res Function(_$PostCarForSaleModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? postedAgo = null,
    Object? content = null,
    Object? images = null,
    Object? user = null,
    Object? postCarForSale = null,
    Object? price = freezed,
    Object? per = null,
    Object? service = freezed,
    Object? serviceType = null,
  }) {
    return _then(_$PostCarForSaleModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      postedAgo: null == postedAgo
          ? _value.postedAgo
          : postedAgo // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<PostImageModel>,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as PostUserModel,
      postCarForSale: null == postCarForSale
          ? _value.postCarForSale
          : postCarForSale // ignore: cast_nullable_to_non_nullable
              as PostCarForSaleData,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as PostServiceModel?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as PostServiceTypeModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $PostCarForSaleDataCopyWith<$Res> get postCarForSale {
    return $PostCarForSaleDataCopyWith<$Res>(_value.postCarForSale, (value) {
      return _then(_value.copyWith(postCarForSale: value));
    });
  }
}

/// @nodoc

@jsonSerializable
class _$PostCarForSaleModelImpl extends PostCarForSaleModel {
  const _$PostCarForSaleModelImpl(
      {required this.id,
      required this.phoneNumber,
      required this.address,
      required this.postedAgo,
      required this.content,
      required final List<PostImageModel> images,
      required this.user,
      required this.postCarForSale,
      @JsonKey(fromJson: _priceFromJson) required this.price,
      required this.per,
      required this.service,
      required this.serviceType,
      final String? $type})
      : _images = images,
        $type = $type ?? 'postCarForSale',
        super._();

  factory _$PostCarForSaleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostCarForSaleModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? phoneNumber;
  @override
  final String? address;
  @override
  final String postedAgo;
  @override
  final String content;
  final List<PostImageModel> _images;
  @override
  List<PostImageModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final PostUserModel user;
//
  @override
  final PostCarForSaleData postCarForSale;
  @override
  @JsonKey(fromJson: _priceFromJson)
  final double? price;
  @override
  final CarPerUnit per;
  @override
  final PostServiceModel? service;
  @override
  final PostServiceTypeModel serviceType;

  @JsonKey(name: 'model_to_load')
  final String $type;

  @override
  String toString() {
    return 'PostModel.forSale(id: $id, phoneNumber: $phoneNumber, address: $address, postedAgo: $postedAgo, content: $content, images: $images, user: $user, postCarForSale: $postCarForSale, price: $price, per: $per, service: $service, serviceType: $serviceType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostCarForSaleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.postedAgo, postedAgo) ||
                other.postedAgo == postedAgo) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.postCarForSale, postCarForSale) ||
                other.postCarForSale == postCarForSale) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      phoneNumber,
      address,
      postedAgo,
      content,
      const DeepCollectionEquality().hash(_images),
      user,
      postCarForSale,
      price,
      per,
      service,
      serviceType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostCarForSaleModelImplCopyWith<_$PostCarForSaleModelImpl> get copyWith =>
      __$$PostCarForSaleModelImplCopyWithImpl<_$PostCarForSaleModelImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forSale,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forRental,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        sparePart,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        other,
  }) {
    return forSale(id, phoneNumber, address, postedAgo, content, images, user,
        postCarForSale, price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
  }) {
    return forSale?.call(id, phoneNumber, address, postedAgo, content, images,
        user, postCarForSale, price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
    required TResult orElse(),
  }) {
    if (forSale != null) {
      return forSale(id, phoneNumber, address, postedAgo, content, images, user,
          postCarForSale, price, per, service, serviceType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PostCarForSaleModel value) forSale,
    required TResult Function(PostCarForRentalModel value) forRental,
    required TResult Function(PostSparePartModel value) sparePart,
    required TResult Function(PostOtherModel value) other,
  }) {
    return forSale(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PostCarForSaleModel value)? forSale,
    TResult? Function(PostCarForRentalModel value)? forRental,
    TResult? Function(PostSparePartModel value)? sparePart,
    TResult? Function(PostOtherModel value)? other,
  }) {
    return forSale?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PostCarForSaleModel value)? forSale,
    TResult Function(PostCarForRentalModel value)? forRental,
    TResult Function(PostSparePartModel value)? sparePart,
    TResult Function(PostOtherModel value)? other,
    required TResult orElse(),
  }) {
    if (forSale != null) {
      return forSale(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$PostCarForSaleModelImplToJson(
      this,
    );
  }
}

abstract class PostCarForSaleModel extends PostModel {
  const factory PostCarForSaleModel(
          {required final int id,
          required final String? phoneNumber,
          required final String? address,
          required final String postedAgo,
          required final String content,
          required final List<PostImageModel> images,
          required final PostUserModel user,
          required final PostCarForSaleData postCarForSale,
          @JsonKey(fromJson: _priceFromJson) required final double? price,
          required final CarPerUnit per,
          required final PostServiceModel? service,
          required final PostServiceTypeModel serviceType}) =
      _$PostCarForSaleModelImpl;
  const PostCarForSaleModel._() : super._();

  factory PostCarForSaleModel.fromJson(Map<String, dynamic> json) =
      _$PostCarForSaleModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get phoneNumber;
  @override
  String? get address;
  @override
  String get postedAgo;
  @override
  String get content;
  @override
  List<PostImageModel> get images;
  @override
  PostUserModel get user; //
  PostCarForSaleData get postCarForSale;
  @override
  @JsonKey(fromJson: _priceFromJson)
  double? get price;
  @override
  CarPerUnit get per;
  @override
  PostServiceModel? get service;
  @override
  PostServiceTypeModel get serviceType;
  @override
  @JsonKey(ignore: true)
  _$$PostCarForSaleModelImplCopyWith<_$PostCarForSaleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PostCarForRentalModelImplCopyWith<$Res>
    implements $PostModelCopyWith<$Res> {
  factory _$$PostCarForRentalModelImplCopyWith(
          _$PostCarForRentalModelImpl value,
          $Res Function(_$PostCarForRentalModelImpl) then) =
      __$$PostCarForRentalModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? phoneNumber,
      String? address,
      String postedAgo,
      String content,
      List<PostImageModel> images,
      PostUserModel user,
      PostCarForRentalData? postCarForRental,
      @JsonKey(fromJson: _priceFromJson) double? price,
      CarPerUnit per,
      PostServiceModel? service,
      PostServiceTypeModel serviceType});

  @override
  $PostUserModelCopyWith<$Res> get user;
  $PostCarForRentalDataCopyWith<$Res>? get postCarForRental;
  @override
  $PostServiceModelCopyWith<$Res>? get service;
  @override
  $PostServiceTypeModelCopyWith<$Res> get serviceType;
}

/// @nodoc
class __$$PostCarForRentalModelImplCopyWithImpl<$Res>
    extends _$PostModelCopyWithImpl<$Res, _$PostCarForRentalModelImpl>
    implements _$$PostCarForRentalModelImplCopyWith<$Res> {
  __$$PostCarForRentalModelImplCopyWithImpl(_$PostCarForRentalModelImpl _value,
      $Res Function(_$PostCarForRentalModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? postedAgo = null,
    Object? content = null,
    Object? images = null,
    Object? user = null,
    Object? postCarForRental = freezed,
    Object? price = freezed,
    Object? per = null,
    Object? service = freezed,
    Object? serviceType = null,
  }) {
    return _then(_$PostCarForRentalModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      postedAgo: null == postedAgo
          ? _value.postedAgo
          : postedAgo // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<PostImageModel>,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as PostUserModel,
      postCarForRental: freezed == postCarForRental
          ? _value.postCarForRental
          : postCarForRental // ignore: cast_nullable_to_non_nullable
              as PostCarForRentalData?,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as PostServiceModel?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as PostServiceTypeModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $PostCarForRentalDataCopyWith<$Res>? get postCarForRental {
    if (_value.postCarForRental == null) {
      return null;
    }

    return $PostCarForRentalDataCopyWith<$Res>(_value.postCarForRental!,
        (value) {
      return _then(_value.copyWith(postCarForRental: value));
    });
  }
}

/// @nodoc

@jsonSerializable
class _$PostCarForRentalModelImpl extends PostCarForRentalModel {
  const _$PostCarForRentalModelImpl(
      {required this.id,
      required this.phoneNumber,
      required this.address,
      required this.postedAgo,
      required this.content,
      required final List<PostImageModel> images,
      required this.user,
      required this.postCarForRental,
      @JsonKey(fromJson: _priceFromJson) required this.price,
      required this.per,
      required this.service,
      required this.serviceType,
      final String? $type})
      : _images = images,
        $type = $type ?? 'postCarForRental',
        super._();

  factory _$PostCarForRentalModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostCarForRentalModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? phoneNumber;
  @override
  final String? address;
  @override
  final String postedAgo;
  @override
  final String content;
  final List<PostImageModel> _images;
  @override
  List<PostImageModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final PostUserModel user;
//
  @override
  final PostCarForRentalData? postCarForRental;
  @override
  @JsonKey(fromJson: _priceFromJson)
  final double? price;
  @override
  final CarPerUnit per;
  @override
  final PostServiceModel? service;
  @override
  final PostServiceTypeModel serviceType;

  @JsonKey(name: 'model_to_load')
  final String $type;

  @override
  String toString() {
    return 'PostModel.forRental(id: $id, phoneNumber: $phoneNumber, address: $address, postedAgo: $postedAgo, content: $content, images: $images, user: $user, postCarForRental: $postCarForRental, price: $price, per: $per, service: $service, serviceType: $serviceType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostCarForRentalModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.postedAgo, postedAgo) ||
                other.postedAgo == postedAgo) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.postCarForRental, postCarForRental) ||
                other.postCarForRental == postCarForRental) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      phoneNumber,
      address,
      postedAgo,
      content,
      const DeepCollectionEquality().hash(_images),
      user,
      postCarForRental,
      price,
      per,
      service,
      serviceType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostCarForRentalModelImplCopyWith<_$PostCarForRentalModelImpl>
      get copyWith => __$$PostCarForRentalModelImplCopyWithImpl<
          _$PostCarForRentalModelImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forSale,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forRental,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        sparePart,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        other,
  }) {
    return forRental(id, phoneNumber, address, postedAgo, content, images, user,
        postCarForRental, price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
  }) {
    return forRental?.call(id, phoneNumber, address, postedAgo, content, images,
        user, postCarForRental, price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
    required TResult orElse(),
  }) {
    if (forRental != null) {
      return forRental(id, phoneNumber, address, postedAgo, content, images,
          user, postCarForRental, price, per, service, serviceType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PostCarForSaleModel value) forSale,
    required TResult Function(PostCarForRentalModel value) forRental,
    required TResult Function(PostSparePartModel value) sparePart,
    required TResult Function(PostOtherModel value) other,
  }) {
    return forRental(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PostCarForSaleModel value)? forSale,
    TResult? Function(PostCarForRentalModel value)? forRental,
    TResult? Function(PostSparePartModel value)? sparePart,
    TResult? Function(PostOtherModel value)? other,
  }) {
    return forRental?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PostCarForSaleModel value)? forSale,
    TResult Function(PostCarForRentalModel value)? forRental,
    TResult Function(PostSparePartModel value)? sparePart,
    TResult Function(PostOtherModel value)? other,
    required TResult orElse(),
  }) {
    if (forRental != null) {
      return forRental(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$PostCarForRentalModelImplToJson(
      this,
    );
  }
}

abstract class PostCarForRentalModel extends PostModel {
  const factory PostCarForRentalModel(
          {required final int id,
          required final String? phoneNumber,
          required final String? address,
          required final String postedAgo,
          required final String content,
          required final List<PostImageModel> images,
          required final PostUserModel user,
          required final PostCarForRentalData? postCarForRental,
          @JsonKey(fromJson: _priceFromJson) required final double? price,
          required final CarPerUnit per,
          required final PostServiceModel? service,
          required final PostServiceTypeModel serviceType}) =
      _$PostCarForRentalModelImpl;
  const PostCarForRentalModel._() : super._();

  factory PostCarForRentalModel.fromJson(Map<String, dynamic> json) =
      _$PostCarForRentalModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get phoneNumber;
  @override
  String? get address;
  @override
  String get postedAgo;
  @override
  String get content;
  @override
  List<PostImageModel> get images;
  @override
  PostUserModel get user; //
  PostCarForRentalData? get postCarForRental;
  @override
  @JsonKey(fromJson: _priceFromJson)
  double? get price;
  @override
  CarPerUnit get per;
  @override
  PostServiceModel? get service;
  @override
  PostServiceTypeModel get serviceType;
  @override
  @JsonKey(ignore: true)
  _$$PostCarForRentalModelImplCopyWith<_$PostCarForRentalModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PostSparePartModelImplCopyWith<$Res>
    implements $PostModelCopyWith<$Res> {
  factory _$$PostSparePartModelImplCopyWith(_$PostSparePartModelImpl value,
          $Res Function(_$PostSparePartModelImpl) then) =
      __$$PostSparePartModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? phoneNumber,
      String? address,
      String postedAgo,
      String content,
      List<PostImageModel> images,
      PostUserModel user,
      PostSparePartsData postSparePart,
      @JsonKey(fromJson: _priceFromJson) double? price,
      CarPerUnit per,
      PostServiceModel? service,
      PostServiceTypeModel serviceType});

  @override
  $PostUserModelCopyWith<$Res> get user;
  $PostSparePartsDataCopyWith<$Res> get postSparePart;
  @override
  $PostServiceModelCopyWith<$Res>? get service;
  @override
  $PostServiceTypeModelCopyWith<$Res> get serviceType;
}

/// @nodoc
class __$$PostSparePartModelImplCopyWithImpl<$Res>
    extends _$PostModelCopyWithImpl<$Res, _$PostSparePartModelImpl>
    implements _$$PostSparePartModelImplCopyWith<$Res> {
  __$$PostSparePartModelImplCopyWithImpl(_$PostSparePartModelImpl _value,
      $Res Function(_$PostSparePartModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? postedAgo = null,
    Object? content = null,
    Object? images = null,
    Object? user = null,
    Object? postSparePart = null,
    Object? price = freezed,
    Object? per = null,
    Object? service = freezed,
    Object? serviceType = null,
  }) {
    return _then(_$PostSparePartModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      postedAgo: null == postedAgo
          ? _value.postedAgo
          : postedAgo // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<PostImageModel>,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as PostUserModel,
      postSparePart: null == postSparePart
          ? _value.postSparePart
          : postSparePart // ignore: cast_nullable_to_non_nullable
              as PostSparePartsData,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as PostServiceModel?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as PostServiceTypeModel,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $PostSparePartsDataCopyWith<$Res> get postSparePart {
    return $PostSparePartsDataCopyWith<$Res>(_value.postSparePart, (value) {
      return _then(_value.copyWith(postSparePart: value));
    });
  }
}

/// @nodoc

@jsonSerializable
class _$PostSparePartModelImpl extends PostSparePartModel {
  const _$PostSparePartModelImpl(
      {required this.id,
      required this.phoneNumber,
      required this.address,
      required this.postedAgo,
      required this.content,
      required final List<PostImageModel> images,
      required this.user,
      required this.postSparePart,
      @JsonKey(fromJson: _priceFromJson) required this.price,
      required this.per,
      required this.service,
      required this.serviceType,
      final String? $type})
      : _images = images,
        $type = $type ?? 'postSparePart',
        super._();

  factory _$PostSparePartModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostSparePartModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? phoneNumber;
  @override
  final String? address;
  @override
  final String postedAgo;
  @override
  final String content;
  final List<PostImageModel> _images;
  @override
  List<PostImageModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final PostUserModel user;
//
  @override
  final PostSparePartsData postSparePart;
  @override
  @JsonKey(fromJson: _priceFromJson)
  final double? price;
  @override
  final CarPerUnit per;
  @override
  final PostServiceModel? service;
  @override
  final PostServiceTypeModel serviceType;

  @JsonKey(name: 'model_to_load')
  final String $type;

  @override
  String toString() {
    return 'PostModel.sparePart(id: $id, phoneNumber: $phoneNumber, address: $address, postedAgo: $postedAgo, content: $content, images: $images, user: $user, postSparePart: $postSparePart, price: $price, per: $per, service: $service, serviceType: $serviceType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostSparePartModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.postedAgo, postedAgo) ||
                other.postedAgo == postedAgo) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.postSparePart, postSparePart) ||
                other.postSparePart == postSparePart) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      phoneNumber,
      address,
      postedAgo,
      content,
      const DeepCollectionEquality().hash(_images),
      user,
      postSparePart,
      price,
      per,
      service,
      serviceType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostSparePartModelImplCopyWith<_$PostSparePartModelImpl> get copyWith =>
      __$$PostSparePartModelImplCopyWithImpl<_$PostSparePartModelImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forSale,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forRental,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        sparePart,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        other,
  }) {
    return sparePart(id, phoneNumber, address, postedAgo, content, images, user,
        postSparePart, price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
  }) {
    return sparePart?.call(id, phoneNumber, address, postedAgo, content, images,
        user, postSparePart, price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
    required TResult orElse(),
  }) {
    if (sparePart != null) {
      return sparePart(id, phoneNumber, address, postedAgo, content, images,
          user, postSparePart, price, per, service, serviceType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PostCarForSaleModel value) forSale,
    required TResult Function(PostCarForRentalModel value) forRental,
    required TResult Function(PostSparePartModel value) sparePart,
    required TResult Function(PostOtherModel value) other,
  }) {
    return sparePart(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PostCarForSaleModel value)? forSale,
    TResult? Function(PostCarForRentalModel value)? forRental,
    TResult? Function(PostSparePartModel value)? sparePart,
    TResult? Function(PostOtherModel value)? other,
  }) {
    return sparePart?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PostCarForSaleModel value)? forSale,
    TResult Function(PostCarForRentalModel value)? forRental,
    TResult Function(PostSparePartModel value)? sparePart,
    TResult Function(PostOtherModel value)? other,
    required TResult orElse(),
  }) {
    if (sparePart != null) {
      return sparePart(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$PostSparePartModelImplToJson(
      this,
    );
  }
}

abstract class PostSparePartModel extends PostModel {
  const factory PostSparePartModel(
          {required final int id,
          required final String? phoneNumber,
          required final String? address,
          required final String postedAgo,
          required final String content,
          required final List<PostImageModel> images,
          required final PostUserModel user,
          required final PostSparePartsData postSparePart,
          @JsonKey(fromJson: _priceFromJson) required final double? price,
          required final CarPerUnit per,
          required final PostServiceModel? service,
          required final PostServiceTypeModel serviceType}) =
      _$PostSparePartModelImpl;
  const PostSparePartModel._() : super._();

  factory PostSparePartModel.fromJson(Map<String, dynamic> json) =
      _$PostSparePartModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get phoneNumber;
  @override
  String? get address;
  @override
  String get postedAgo;
  @override
  String get content;
  @override
  List<PostImageModel> get images;
  @override
  PostUserModel get user; //
  PostSparePartsData get postSparePart;
  @override
  @JsonKey(fromJson: _priceFromJson)
  double? get price;
  @override
  CarPerUnit get per;
  @override
  PostServiceModel? get service;
  @override
  PostServiceTypeModel get serviceType;
  @override
  @JsonKey(ignore: true)
  _$$PostSparePartModelImplCopyWith<_$PostSparePartModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PostOtherModelImplCopyWith<$Res>
    implements $PostModelCopyWith<$Res> {
  factory _$$PostOtherModelImplCopyWith(_$PostOtherModelImpl value,
          $Res Function(_$PostOtherModelImpl) then) =
      __$$PostOtherModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String? phoneNumber,
      String? address,
      String postedAgo,
      String content,
      List<PostImageModel> images,
      PostUserModel user,
      @JsonKey(fromJson: _priceFromJson) double? price,
      CarPerUnit per,
      PostServiceModel? service,
      PostServiceTypeModel serviceType});

  @override
  $PostUserModelCopyWith<$Res> get user;
  @override
  $PostServiceModelCopyWith<$Res>? get service;
  @override
  $PostServiceTypeModelCopyWith<$Res> get serviceType;
}

/// @nodoc
class __$$PostOtherModelImplCopyWithImpl<$Res>
    extends _$PostModelCopyWithImpl<$Res, _$PostOtherModelImpl>
    implements _$$PostOtherModelImplCopyWith<$Res> {
  __$$PostOtherModelImplCopyWithImpl(
      _$PostOtherModelImpl _value, $Res Function(_$PostOtherModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? postedAgo = null,
    Object? content = null,
    Object? images = null,
    Object? user = null,
    Object? price = freezed,
    Object? per = null,
    Object? service = freezed,
    Object? serviceType = null,
  }) {
    return _then(_$PostOtherModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      postedAgo: null == postedAgo
          ? _value.postedAgo
          : postedAgo // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<PostImageModel>,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as PostUserModel,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double?,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as CarPerUnit,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as PostServiceModel?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as PostServiceTypeModel,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostOtherModelImpl extends PostOtherModel {
  const _$PostOtherModelImpl(
      {required this.id,
      required this.phoneNumber,
      required this.address,
      required this.postedAgo,
      required this.content,
      required final List<PostImageModel> images,
      required this.user,
      @JsonKey(fromJson: _priceFromJson) required this.price,
      required this.per,
      required this.service,
      required this.serviceType,
      final String? $type})
      : _images = images,
        $type = $type ?? 'other',
        super._();

  factory _$PostOtherModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostOtherModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? phoneNumber;
  @override
  final String? address;
  @override
  final String postedAgo;
  @override
  final String content;
  final List<PostImageModel> _images;
  @override
  List<PostImageModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final PostUserModel user;
//
  @override
  @JsonKey(fromJson: _priceFromJson)
  final double? price;
  @override
  final CarPerUnit per;
  @override
  final PostServiceModel? service;
  @override
  final PostServiceTypeModel serviceType;

  @JsonKey(name: 'model_to_load')
  final String $type;

  @override
  String toString() {
    return 'PostModel.other(id: $id, phoneNumber: $phoneNumber, address: $address, postedAgo: $postedAgo, content: $content, images: $images, user: $user, price: $price, per: $per, service: $service, serviceType: $serviceType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostOtherModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.postedAgo, postedAgo) ||
                other.postedAgo == postedAgo) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      phoneNumber,
      address,
      postedAgo,
      content,
      const DeepCollectionEquality().hash(_images),
      user,
      price,
      per,
      service,
      serviceType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostOtherModelImplCopyWith<_$PostOtherModelImpl> get copyWith =>
      __$$PostOtherModelImplCopyWithImpl<_$PostOtherModelImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forSale,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        forRental,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        sparePart,
    required TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)
        other,
  }) {
    return other(id, phoneNumber, address, postedAgo, content, images, user,
        price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult? Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
  }) {
    return other?.call(id, phoneNumber, address, postedAgo, content, images,
        user, price, per, service, serviceType);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForSaleData postCarForSale,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forSale,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostCarForRentalData? postCarForRental,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        forRental,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            PostSparePartsData postSparePart,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        sparePart,
    TResult Function(
            int id,
            String? phoneNumber,
            String? address,
            String postedAgo,
            String content,
            List<PostImageModel> images,
            PostUserModel user,
            @JsonKey(fromJson: _priceFromJson) double? price,
            CarPerUnit per,
            PostServiceModel? service,
            PostServiceTypeModel serviceType)?
        other,
    required TResult orElse(),
  }) {
    if (other != null) {
      return other(id, phoneNumber, address, postedAgo, content, images, user,
          price, per, service, serviceType);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PostCarForSaleModel value) forSale,
    required TResult Function(PostCarForRentalModel value) forRental,
    required TResult Function(PostSparePartModel value) sparePart,
    required TResult Function(PostOtherModel value) other,
  }) {
    return other(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PostCarForSaleModel value)? forSale,
    TResult? Function(PostCarForRentalModel value)? forRental,
    TResult? Function(PostSparePartModel value)? sparePart,
    TResult? Function(PostOtherModel value)? other,
  }) {
    return other?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PostCarForSaleModel value)? forSale,
    TResult Function(PostCarForRentalModel value)? forRental,
    TResult Function(PostSparePartModel value)? sparePart,
    TResult Function(PostOtherModel value)? other,
    required TResult orElse(),
  }) {
    if (other != null) {
      return other(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$PostOtherModelImplToJson(
      this,
    );
  }
}

abstract class PostOtherModel extends PostModel {
  const factory PostOtherModel(
      {required final int id,
      required final String? phoneNumber,
      required final String? address,
      required final String postedAgo,
      required final String content,
      required final List<PostImageModel> images,
      required final PostUserModel user,
      @JsonKey(fromJson: _priceFromJson) required final double? price,
      required final CarPerUnit per,
      required final PostServiceModel? service,
      required final PostServiceTypeModel serviceType}) = _$PostOtherModelImpl;
  const PostOtherModel._() : super._();

  factory PostOtherModel.fromJson(Map<String, dynamic> json) =
      _$PostOtherModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get phoneNumber;
  @override
  String? get address;
  @override
  String get postedAgo;
  @override
  String get content;
  @override
  List<PostImageModel> get images;
  @override
  PostUserModel get user;
  @override //
  @JsonKey(fromJson: _priceFromJson)
  double? get price;
  @override
  CarPerUnit get per;
  @override
  PostServiceModel? get service;
  @override
  PostServiceTypeModel get serviceType;
  @override
  @JsonKey(ignore: true)
  _$$PostOtherModelImplCopyWith<_$PostOtherModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostUserModel _$PostUserModelFromJson(Map<String, dynamic> json) {
  return _PostUserModel.fromJson(json);
}

/// @nodoc
mixin _$PostUserModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  UserType get userType => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostUserModelCopyWith<PostUserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostUserModelCopyWith<$Res> {
  factory $PostUserModelCopyWith(
          PostUserModel value, $Res Function(PostUserModel) then) =
      _$PostUserModelCopyWithImpl<$Res, PostUserModel>;
  @useResult
  $Res call({int id, String name, UserType userType, String? phone});
}

/// @nodoc
class _$PostUserModelCopyWithImpl<$Res, $Val extends PostUserModel>
    implements $PostUserModelCopyWith<$Res> {
  _$PostUserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? userType = null,
    Object? phone = freezed,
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
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostUserModelImplCopyWith<$Res>
    implements $PostUserModelCopyWith<$Res> {
  factory _$$PostUserModelImplCopyWith(
          _$PostUserModelImpl value, $Res Function(_$PostUserModelImpl) then) =
      __$$PostUserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, UserType userType, String? phone});
}

/// @nodoc
class __$$PostUserModelImplCopyWithImpl<$Res>
    extends _$PostUserModelCopyWithImpl<$Res, _$PostUserModelImpl>
    implements _$$PostUserModelImplCopyWith<$Res> {
  __$$PostUserModelImplCopyWithImpl(
      _$PostUserModelImpl _value, $Res Function(_$PostUserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? userType = null,
    Object? phone = freezed,
  }) {
    return _then(_$PostUserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      userType: null == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as UserType,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostUserModelImpl implements _PostUserModel {
  const _$PostUserModelImpl(
      {required this.id,
      required this.name,
      required this.userType,
      required this.phone});

  factory _$PostUserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostUserModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final UserType userType;
  @override
  final String? phone;

  @override
  String toString() {
    return 'PostUserModel(id: $id, name: $name, userType: $userType, phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostUserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, userType, phone);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostUserModelImplCopyWith<_$PostUserModelImpl> get copyWith =>
      __$$PostUserModelImplCopyWithImpl<_$PostUserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostUserModelImplToJson(
      this,
    );
  }
}

abstract class _PostUserModel implements PostUserModel {
  const factory _PostUserModel(
      {required final int id,
      required final String name,
      required final UserType userType,
      required final String? phone}) = _$PostUserModelImpl;

  factory _PostUserModel.fromJson(Map<String, dynamic> json) =
      _$PostUserModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  UserType get userType;
  @override
  String? get phone;
  @override
  @JsonKey(ignore: true)
  _$$PostUserModelImplCopyWith<_$PostUserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostServiceModel _$PostServiceModelFromJson(Map<String, dynamic> json) {
  return _PostServiceModel.fromJson(json);
}

/// @nodoc
mixin _$PostServiceModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostServiceModelCopyWith<PostServiceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostServiceModelCopyWith<$Res> {
  factory $PostServiceModelCopyWith(
          PostServiceModel value, $Res Function(PostServiceModel) then) =
      _$PostServiceModelCopyWithImpl<$Res, PostServiceModel>;
  @useResult
  $Res call({int id, String name, String? address});
}

/// @nodoc
class _$PostServiceModelCopyWithImpl<$Res, $Val extends PostServiceModel>
    implements $PostServiceModelCopyWith<$Res> {
  _$PostServiceModelCopyWithImpl(this._value, this._then);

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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostServiceModelImplCopyWith<$Res>
    implements $PostServiceModelCopyWith<$Res> {
  factory _$$PostServiceModelImplCopyWith(_$PostServiceModelImpl value,
          $Res Function(_$PostServiceModelImpl) then) =
      __$$PostServiceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String? address});
}

/// @nodoc
class __$$PostServiceModelImplCopyWithImpl<$Res>
    extends _$PostServiceModelCopyWithImpl<$Res, _$PostServiceModelImpl>
    implements _$$PostServiceModelImplCopyWith<$Res> {
  __$$PostServiceModelImplCopyWithImpl(_$PostServiceModelImpl _value,
      $Res Function(_$PostServiceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = freezed,
  }) {
    return _then(_$PostServiceModelImpl(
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
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostServiceModelImpl implements _PostServiceModel {
  const _$PostServiceModelImpl(
      {required this.id, required this.name, required this.address});

  factory _$PostServiceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostServiceModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? address;

  @override
  String toString() {
    return 'PostServiceModel(id: $id, name: $name, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostServiceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, address);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostServiceModelImplCopyWith<_$PostServiceModelImpl> get copyWith =>
      __$$PostServiceModelImplCopyWithImpl<_$PostServiceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostServiceModelImplToJson(
      this,
    );
  }
}

abstract class _PostServiceModel implements PostServiceModel {
  const factory _PostServiceModel(
      {required final int id,
      required final String name,
      required final String? address}) = _$PostServiceModelImpl;

  factory _PostServiceModel.fromJson(Map<String, dynamic> json) =
      _$PostServiceModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get address;
  @override
  @JsonKey(ignore: true)
  _$$PostServiceModelImplCopyWith<_$PostServiceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostServiceTypeModel _$PostServiceTypeModelFromJson(Map<String, dynamic> json) {
  return _PostServiceTypeModel.fromJson(json);
}

/// @nodoc
mixin _$PostServiceTypeModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostServiceTypeModelCopyWith<PostServiceTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostServiceTypeModelCopyWith<$Res> {
  factory $PostServiceTypeModelCopyWith(PostServiceTypeModel value,
          $Res Function(PostServiceTypeModel) then) =
      _$PostServiceTypeModelCopyWithImpl<$Res, PostServiceTypeModel>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$PostServiceTypeModelCopyWithImpl<$Res,
        $Val extends PostServiceTypeModel>
    implements $PostServiceTypeModelCopyWith<$Res> {
  _$PostServiceTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostServiceTypeModelImplCopyWith<$Res>
    implements $PostServiceTypeModelCopyWith<$Res> {
  factory _$$PostServiceTypeModelImplCopyWith(_$PostServiceTypeModelImpl value,
          $Res Function(_$PostServiceTypeModelImpl) then) =
      __$$PostServiceTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$PostServiceTypeModelImplCopyWithImpl<$Res>
    extends _$PostServiceTypeModelCopyWithImpl<$Res, _$PostServiceTypeModelImpl>
    implements _$$PostServiceTypeModelImplCopyWith<$Res> {
  __$$PostServiceTypeModelImplCopyWithImpl(_$PostServiceTypeModelImpl _value,
      $Res Function(_$PostServiceTypeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$PostServiceTypeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostServiceTypeModelImpl implements _PostServiceTypeModel {
  const _$PostServiceTypeModelImpl({required this.id, required this.name});

  factory _$PostServiceTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostServiceTypeModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'PostServiceTypeModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostServiceTypeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostServiceTypeModelImplCopyWith<_$PostServiceTypeModelImpl>
      get copyWith =>
          __$$PostServiceTypeModelImplCopyWithImpl<_$PostServiceTypeModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostServiceTypeModelImplToJson(
      this,
    );
  }
}

abstract class _PostServiceTypeModel implements PostServiceTypeModel {
  const factory _PostServiceTypeModel(
      {required final int id,
      required final String name}) = _$PostServiceTypeModelImpl;

  factory _PostServiceTypeModel.fromJson(Map<String, dynamic> json) =
      _$PostServiceTypeModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$PostServiceTypeModelImplCopyWith<_$PostServiceTypeModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PostImageModel _$PostImageModelFromJson(Map<String, dynamic> json) {
  return _PostImageModel.fromJson(json);
}

/// @nodoc
mixin _$PostImageModel {
  int get id => throw _privateConstructorUsedError;
  String get imagePath => throw _privateConstructorUsedError;
  int get postId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostImageModelCopyWith<PostImageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostImageModelCopyWith<$Res> {
  factory $PostImageModelCopyWith(
          PostImageModel value, $Res Function(PostImageModel) then) =
      _$PostImageModelCopyWithImpl<$Res, PostImageModel>;
  @useResult
  $Res call({int id, String imagePath, int postId});
}

/// @nodoc
class _$PostImageModelCopyWithImpl<$Res, $Val extends PostImageModel>
    implements $PostImageModelCopyWith<$Res> {
  _$PostImageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? imagePath = null,
    Object? postId = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostImageModelImplCopyWith<$Res>
    implements $PostImageModelCopyWith<$Res> {
  factory _$$PostImageModelImplCopyWith(_$PostImageModelImpl value,
          $Res Function(_$PostImageModelImpl) then) =
      __$$PostImageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String imagePath, int postId});
}

/// @nodoc
class __$$PostImageModelImplCopyWithImpl<$Res>
    extends _$PostImageModelCopyWithImpl<$Res, _$PostImageModelImpl>
    implements _$$PostImageModelImplCopyWith<$Res> {
  __$$PostImageModelImplCopyWithImpl(
      _$PostImageModelImpl _value, $Res Function(_$PostImageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? imagePath = null,
    Object? postId = null,
  }) {
    return _then(_$PostImageModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostImageModelImpl implements _PostImageModel {
  const _$PostImageModelImpl(
      {required this.id, required this.imagePath, required this.postId});

  factory _$PostImageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostImageModelImplFromJson(json);

  @override
  final int id;
  @override
  final String imagePath;
  @override
  final int postId;

  @override
  String toString() {
    return 'PostImageModel(id: $id, imagePath: $imagePath, postId: $postId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostImageModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.postId, postId) || other.postId == postId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, imagePath, postId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostImageModelImplCopyWith<_$PostImageModelImpl> get copyWith =>
      __$$PostImageModelImplCopyWithImpl<_$PostImageModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostImageModelImplToJson(
      this,
    );
  }
}

abstract class _PostImageModel implements PostImageModel {
  const factory _PostImageModel(
      {required final int id,
      required final String imagePath,
      required final int postId}) = _$PostImageModelImpl;

  factory _PostImageModel.fromJson(Map<String, dynamic> json) =
      _$PostImageModelImpl.fromJson;

  @override
  int get id;
  @override
  String get imagePath;
  @override
  int get postId;
  @override
  @JsonKey(ignore: true)
  _$$PostImageModelImplCopyWith<_$PostImageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostBrandModel _$PostBrandModelFromJson(Map<String, dynamic> json) {
  return _PostBrandModel.fromJson(json);
}

/// @nodoc
mixin _$PostBrandModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostBrandModelCopyWith<PostBrandModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostBrandModelCopyWith<$Res> {
  factory $PostBrandModelCopyWith(
          PostBrandModel value, $Res Function(PostBrandModel) then) =
      _$PostBrandModelCopyWithImpl<$Res, PostBrandModel>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$PostBrandModelCopyWithImpl<$Res, $Val extends PostBrandModel>
    implements $PostBrandModelCopyWith<$Res> {
  _$PostBrandModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PostBrandModelImplCopyWith<$Res>
    implements $PostBrandModelCopyWith<$Res> {
  factory _$$PostBrandModelImplCopyWith(_$PostBrandModelImpl value,
          $Res Function(_$PostBrandModelImpl) then) =
      __$$PostBrandModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$PostBrandModelImplCopyWithImpl<$Res>
    extends _$PostBrandModelCopyWithImpl<$Res, _$PostBrandModelImpl>
    implements _$$PostBrandModelImplCopyWith<$Res> {
  __$$PostBrandModelImplCopyWithImpl(
      _$PostBrandModelImpl _value, $Res Function(_$PostBrandModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$PostBrandModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostBrandModelImpl implements _PostBrandModel {
  const _$PostBrandModelImpl({required this.id, required this.name});

  factory _$PostBrandModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostBrandModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;

  @override
  String toString() {
    return 'PostBrandModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostBrandModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostBrandModelImplCopyWith<_$PostBrandModelImpl> get copyWith =>
      __$$PostBrandModelImplCopyWithImpl<_$PostBrandModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostBrandModelImplToJson(
      this,
    );
  }
}

abstract class _PostBrandModel implements PostBrandModel {
  const factory _PostBrandModel(
      {required final int id,
      required final String name}) = _$PostBrandModelImpl;

  factory _PostBrandModel.fromJson(Map<String, dynamic> json) =
      _$PostBrandModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$PostBrandModelImplCopyWith<_$PostBrandModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostModelModel _$PostModelModelFromJson(Map<String, dynamic> json) {
  return _PostModelModel.fromJson(json);
}

/// @nodoc
mixin _$PostModelModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostModelModelCopyWith<PostModelModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostModelModelCopyWith<$Res> {
  factory $PostModelModelCopyWith(
          PostModelModel value, $Res Function(PostModelModel) then) =
      _$PostModelModelCopyWithImpl<$Res, PostModelModel>;
  @useResult
  $Res call({int id, String name, int brandId});
}

/// @nodoc
class _$PostModelModelCopyWithImpl<$Res, $Val extends PostModelModel>
    implements $PostModelModelCopyWith<$Res> {
  _$PostModelModelCopyWithImpl(this._value, this._then);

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
abstract class _$$PostModelModelImplCopyWith<$Res>
    implements $PostModelModelCopyWith<$Res> {
  factory _$$PostModelModelImplCopyWith(_$PostModelModelImpl value,
          $Res Function(_$PostModelModelImpl) then) =
      __$$PostModelModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, int brandId});
}

/// @nodoc
class __$$PostModelModelImplCopyWithImpl<$Res>
    extends _$PostModelModelCopyWithImpl<$Res, _$PostModelModelImpl>
    implements _$$PostModelModelImplCopyWith<$Res> {
  __$$PostModelModelImplCopyWithImpl(
      _$PostModelModelImpl _value, $Res Function(_$PostModelModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? brandId = null,
  }) {
    return _then(_$PostModelModelImpl(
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
class _$PostModelModelImpl implements _PostModelModel {
  const _$PostModelModelImpl(
      {required this.id, required this.name, required this.brandId});

  factory _$PostModelModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostModelModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final int brandId;

  @override
  String toString() {
    return 'PostModelModel(id: $id, name: $name, brandId: $brandId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostModelModelImpl &&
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
  _$$PostModelModelImplCopyWith<_$PostModelModelImpl> get copyWith =>
      __$$PostModelModelImplCopyWithImpl<_$PostModelModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostModelModelImplToJson(
      this,
    );
  }
}

abstract class _PostModelModel implements PostModelModel {
  const factory _PostModelModel(
      {required final int id,
      required final String name,
      required final int brandId}) = _$PostModelModelImpl;

  factory _PostModelModel.fromJson(Map<String, dynamic> json) =
      _$PostModelModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  int get brandId;
  @override
  @JsonKey(ignore: true)
  _$$PostModelModelImplCopyWith<_$PostModelModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostCarForSaleData _$PostCarForSaleDataFromJson(Map<String, dynamic> json) {
  return _PostCarForSaleData.fromJson(json);
}

/// @nodoc
mixin _$PostCarForSaleData {
  int get id => throw _privateConstructorUsedError;
  String get year => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String? get distanceValue => throw _privateConstructorUsedError;
  CarDistanceUnit get unit => throw _privateConstructorUsedError;
  PostBrandModel get brand => throw _privateConstructorUsedError;
  PostModelModel get model => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostCarForSaleDataCopyWith<PostCarForSaleData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostCarForSaleDataCopyWith<$Res> {
  factory $PostCarForSaleDataCopyWith(
          PostCarForSaleData value, $Res Function(PostCarForSaleData) then) =
      _$PostCarForSaleDataCopyWithImpl<$Res, PostCarForSaleData>;
  @useResult
  $Res call(
      {int id,
      String year,
      String color,
      String? distanceValue,
      CarDistanceUnit unit,
      PostBrandModel brand,
      PostModelModel model});

  $PostBrandModelCopyWith<$Res> get brand;
  $PostModelModelCopyWith<$Res> get model;
}

/// @nodoc
class _$PostCarForSaleDataCopyWithImpl<$Res, $Val extends PostCarForSaleData>
    implements $PostCarForSaleDataCopyWith<$Res> {
  _$PostCarForSaleDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? year = null,
    Object? color = null,
    Object? distanceValue = freezed,
    Object? unit = null,
    Object? brand = null,
    Object? model = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      distanceValue: freezed == distanceValue
          ? _value.distanceValue
          : distanceValue // ignore: cast_nullable_to_non_nullable
              as String?,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as CarDistanceUnit,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as PostBrandModel,
      model: null == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as PostModelModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PostBrandModelCopyWith<$Res> get brand {
    return $PostBrandModelCopyWith<$Res>(_value.brand, (value) {
      return _then(_value.copyWith(brand: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PostModelModelCopyWith<$Res> get model {
    return $PostModelModelCopyWith<$Res>(_value.model, (value) {
      return _then(_value.copyWith(model: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PostCarForSaleDataImplCopyWith<$Res>
    implements $PostCarForSaleDataCopyWith<$Res> {
  factory _$$PostCarForSaleDataImplCopyWith(_$PostCarForSaleDataImpl value,
          $Res Function(_$PostCarForSaleDataImpl) then) =
      __$$PostCarForSaleDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String year,
      String color,
      String? distanceValue,
      CarDistanceUnit unit,
      PostBrandModel brand,
      PostModelModel model});

  @override
  $PostBrandModelCopyWith<$Res> get brand;
  @override
  $PostModelModelCopyWith<$Res> get model;
}

/// @nodoc
class __$$PostCarForSaleDataImplCopyWithImpl<$Res>
    extends _$PostCarForSaleDataCopyWithImpl<$Res, _$PostCarForSaleDataImpl>
    implements _$$PostCarForSaleDataImplCopyWith<$Res> {
  __$$PostCarForSaleDataImplCopyWithImpl(_$PostCarForSaleDataImpl _value,
      $Res Function(_$PostCarForSaleDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? year = null,
    Object? color = null,
    Object? distanceValue = freezed,
    Object? unit = null,
    Object? brand = null,
    Object? model = null,
  }) {
    return _then(_$PostCarForSaleDataImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      distanceValue: freezed == distanceValue
          ? _value.distanceValue
          : distanceValue // ignore: cast_nullable_to_non_nullable
              as String?,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as CarDistanceUnit,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as PostBrandModel,
      model: null == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as PostModelModel,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostCarForSaleDataImpl implements _PostCarForSaleData {
  const _$PostCarForSaleDataImpl(
      {required this.id,
      required this.year,
      required this.color,
      required this.distanceValue,
      required this.unit,
      required this.brand,
      required this.model});

  factory _$PostCarForSaleDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostCarForSaleDataImplFromJson(json);

  @override
  final int id;
  @override
  final String year;
  @override
  final String color;
  @override
  final String? distanceValue;
  @override
  final CarDistanceUnit unit;
  @override
  final PostBrandModel brand;
  @override
  final PostModelModel model;

  @override
  String toString() {
    return 'PostCarForSaleData(id: $id, year: $year, color: $color, distanceValue: $distanceValue, unit: $unit, brand: $brand, model: $model)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostCarForSaleDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.distanceValue, distanceValue) ||
                other.distanceValue == distanceValue) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.model, model) || other.model == model));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, year, color, distanceValue, unit, brand, model);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostCarForSaleDataImplCopyWith<_$PostCarForSaleDataImpl> get copyWith =>
      __$$PostCarForSaleDataImplCopyWithImpl<_$PostCarForSaleDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostCarForSaleDataImplToJson(
      this,
    );
  }
}

abstract class _PostCarForSaleData implements PostCarForSaleData {
  const factory _PostCarForSaleData(
      {required final int id,
      required final String year,
      required final String color,
      required final String? distanceValue,
      required final CarDistanceUnit unit,
      required final PostBrandModel brand,
      required final PostModelModel model}) = _$PostCarForSaleDataImpl;

  factory _PostCarForSaleData.fromJson(Map<String, dynamic> json) =
      _$PostCarForSaleDataImpl.fromJson;

  @override
  int get id;
  @override
  String get year;
  @override
  String get color;
  @override
  String? get distanceValue;
  @override
  CarDistanceUnit get unit;
  @override
  PostBrandModel get brand;
  @override
  PostModelModel get model;
  @override
  @JsonKey(ignore: true)
  _$$PostCarForSaleDataImplCopyWith<_$PostCarForSaleDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostCarForRentalData _$PostCarForRentalDataFromJson(Map<String, dynamic> json) {
  return _PostCarForRentalData.fromJson(json);
}

/// @nodoc
mixin _$PostCarForRentalData {
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostCarForRentalDataCopyWith<$Res> {
  factory $PostCarForRentalDataCopyWith(PostCarForRentalData value,
          $Res Function(PostCarForRentalData) then) =
      _$PostCarForRentalDataCopyWithImpl<$Res, PostCarForRentalData>;
}

/// @nodoc
class _$PostCarForRentalDataCopyWithImpl<$Res,
        $Val extends PostCarForRentalData>
    implements $PostCarForRentalDataCopyWith<$Res> {
  _$PostCarForRentalDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$PostCarForRentalDataImplCopyWith<$Res> {
  factory _$$PostCarForRentalDataImplCopyWith(_$PostCarForRentalDataImpl value,
          $Res Function(_$PostCarForRentalDataImpl) then) =
      __$$PostCarForRentalDataImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PostCarForRentalDataImplCopyWithImpl<$Res>
    extends _$PostCarForRentalDataCopyWithImpl<$Res, _$PostCarForRentalDataImpl>
    implements _$$PostCarForRentalDataImplCopyWith<$Res> {
  __$$PostCarForRentalDataImplCopyWithImpl(_$PostCarForRentalDataImpl _value,
      $Res Function(_$PostCarForRentalDataImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@jsonSerializable
class _$PostCarForRentalDataImpl implements _PostCarForRentalData {
  const _$PostCarForRentalDataImpl();

  factory _$PostCarForRentalDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostCarForRentalDataImplFromJson(json);

  @override
  String toString() {
    return 'PostCarForRentalData()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostCarForRentalDataImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  Map<String, dynamic> toJson() {
    return _$$PostCarForRentalDataImplToJson(
      this,
    );
  }
}

abstract class _PostCarForRentalData implements PostCarForRentalData {
  const factory _PostCarForRentalData() = _$PostCarForRentalDataImpl;

  factory _PostCarForRentalData.fromJson(Map<String, dynamic> json) =
      _$PostCarForRentalDataImpl.fromJson;
}

PostSparePartsData _$PostSparePartsDataFromJson(Map<String, dynamic> json) {
  return _PostSparePart.fromJson(json);
}

/// @nodoc
mixin _$PostSparePartsData {
  int get id => throw _privateConstructorUsedError;
  String get fromYear => throw _privateConstructorUsedError;
  String get toYear => throw _privateConstructorUsedError;
  PostBrandModel get brand => throw _privateConstructorUsedError;
  PostModelModel get model => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostSparePartsDataCopyWith<PostSparePartsData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostSparePartsDataCopyWith<$Res> {
  factory $PostSparePartsDataCopyWith(
          PostSparePartsData value, $Res Function(PostSparePartsData) then) =
      _$PostSparePartsDataCopyWithImpl<$Res, PostSparePartsData>;
  @useResult
  $Res call(
      {int id,
      String fromYear,
      String toYear,
      PostBrandModel brand,
      PostModelModel model});

  $PostBrandModelCopyWith<$Res> get brand;
  $PostModelModelCopyWith<$Res> get model;
}

/// @nodoc
class _$PostSparePartsDataCopyWithImpl<$Res, $Val extends PostSparePartsData>
    implements $PostSparePartsDataCopyWith<$Res> {
  _$PostSparePartsDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromYear = null,
    Object? toYear = null,
    Object? brand = null,
    Object? model = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fromYear: null == fromYear
          ? _value.fromYear
          : fromYear // ignore: cast_nullable_to_non_nullable
              as String,
      toYear: null == toYear
          ? _value.toYear
          : toYear // ignore: cast_nullable_to_non_nullable
              as String,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as PostBrandModel,
      model: null == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as PostModelModel,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PostBrandModelCopyWith<$Res> get brand {
    return $PostBrandModelCopyWith<$Res>(_value.brand, (value) {
      return _then(_value.copyWith(brand: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PostModelModelCopyWith<$Res> get model {
    return $PostModelModelCopyWith<$Res>(_value.model, (value) {
      return _then(_value.copyWith(model: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PostSparePartImplCopyWith<$Res>
    implements $PostSparePartsDataCopyWith<$Res> {
  factory _$$PostSparePartImplCopyWith(
          _$PostSparePartImpl value, $Res Function(_$PostSparePartImpl) then) =
      __$$PostSparePartImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String fromYear,
      String toYear,
      PostBrandModel brand,
      PostModelModel model});

  @override
  $PostBrandModelCopyWith<$Res> get brand;
  @override
  $PostModelModelCopyWith<$Res> get model;
}

/// @nodoc
class __$$PostSparePartImplCopyWithImpl<$Res>
    extends _$PostSparePartsDataCopyWithImpl<$Res, _$PostSparePartImpl>
    implements _$$PostSparePartImplCopyWith<$Res> {
  __$$PostSparePartImplCopyWithImpl(
      _$PostSparePartImpl _value, $Res Function(_$PostSparePartImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromYear = null,
    Object? toYear = null,
    Object? brand = null,
    Object? model = null,
  }) {
    return _then(_$PostSparePartImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fromYear: null == fromYear
          ? _value.fromYear
          : fromYear // ignore: cast_nullable_to_non_nullable
              as String,
      toYear: null == toYear
          ? _value.toYear
          : toYear // ignore: cast_nullable_to_non_nullable
              as String,
      brand: null == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as PostBrandModel,
      model: null == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as PostModelModel,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostSparePartImpl implements _PostSparePart {
  const _$PostSparePartImpl(
      {required this.id,
      required this.fromYear,
      required this.toYear,
      required this.brand,
      required this.model});

  factory _$PostSparePartImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostSparePartImplFromJson(json);

  @override
  final int id;
  @override
  final String fromYear;
  @override
  final String toYear;
  @override
  final PostBrandModel brand;
  @override
  final PostModelModel model;

  @override
  String toString() {
    return 'PostSparePartsData(id: $id, fromYear: $fromYear, toYear: $toYear, brand: $brand, model: $model)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostSparePartImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromYear, fromYear) ||
                other.fromYear == fromYear) &&
            (identical(other.toYear, toYear) || other.toYear == toYear) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.model, model) || other.model == model));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, fromYear, toYear, brand, model);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostSparePartImplCopyWith<_$PostSparePartImpl> get copyWith =>
      __$$PostSparePartImplCopyWithImpl<_$PostSparePartImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostSparePartImplToJson(
      this,
    );
  }
}

abstract class _PostSparePart implements PostSparePartsData {
  const factory _PostSparePart(
      {required final int id,
      required final String fromYear,
      required final String toYear,
      required final PostBrandModel brand,
      required final PostModelModel model}) = _$PostSparePartImpl;

  factory _PostSparePart.fromJson(Map<String, dynamic> json) =
      _$PostSparePartImpl.fromJson;

  @override
  int get id;
  @override
  String get fromYear;
  @override
  String get toYear;
  @override
  PostBrandModel get brand;
  @override
  PostModelModel get model;
  @override
  @JsonKey(ignore: true)
  _$$PostSparePartImplCopyWith<_$PostSparePartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
