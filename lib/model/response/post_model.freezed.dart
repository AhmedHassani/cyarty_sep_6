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
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

PostModel _$PostModelFromJson(Map<String, dynamic> json) {
  return _PostModel.fromJson(json);
}

/// @nodoc
mixin _$PostModel {
  int get id => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  PostStatus get status => throw _privateConstructorUsedError;
  String? get price => throw _privateConstructorUsedError;
  PostPerType get per => throw _privateConstructorUsedError;
  int get serviceTypeId => throw _privateConstructorUsedError;
  int get serviceId => throw _privateConstructorUsedError;
  PostModelToLoad get modelToLoad => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String get postedAgo => throw _privateConstructorUsedError;
  PostUserModel? get user => throw _privateConstructorUsedError;
  PostServiceModel? get service => throw _privateConstructorUsedError;
  PostServiceTypeModel get serviceType => throw _privateConstructorUsedError;
  List<PostImageModel> get images => throw _privateConstructorUsedError;
  PostCarForSaleModel? get postCarForSale => throw _privateConstructorUsedError;
  PostCarForRent? get postSparePart => throw _privateConstructorUsedError;
  PostSparePart? get postModel => throw _privateConstructorUsedError;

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
      String content,
      int userId,
      PostStatus status,
      String? price,
      PostPerType per,
      int serviceTypeId,
      int serviceId,
      PostModelToLoad modelToLoad,
      DateTime createdAt,
      String? phoneNumber,
      String? address,
      String postedAgo,
      PostUserModel? user,
      PostServiceModel? service,
      PostServiceTypeModel serviceType,
      List<PostImageModel> images,
      PostCarForSaleModel? postCarForSale,
      PostCarForRent? postSparePart,
      PostSparePart? postModel});

  $PostUserModelCopyWith<$Res>? get user;
  $PostServiceModelCopyWith<$Res>? get service;
  $PostServiceTypeModelCopyWith<$Res> get serviceType;
  $PostCarForSaleModelCopyWith<$Res>? get postCarForSale;
  $PostCarForRentCopyWith<$Res>? get postSparePart;
  $PostSparePartCopyWith<$Res>? get postModel;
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
    Object? content = null,
    Object? userId = null,
    Object? status = null,
    Object? price = freezed,
    Object? per = null,
    Object? serviceTypeId = null,
    Object? serviceId = null,
    Object? modelToLoad = null,
    Object? createdAt = null,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? postedAgo = null,
    Object? user = freezed,
    Object? service = freezed,
    Object? serviceType = null,
    Object? images = null,
    Object? postCarForSale = freezed,
    Object? postSparePart = freezed,
    Object? postModel = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PostStatus,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as PostPerType,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceId: null == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int,
      modelToLoad: null == modelToLoad
          ? _value.modelToLoad
          : modelToLoad // ignore: cast_nullable_to_non_nullable
              as PostModelToLoad,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as PostUserModel?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as PostServiceModel?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as PostServiceTypeModel,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<PostImageModel>,
      postCarForSale: freezed == postCarForSale
          ? _value.postCarForSale
          : postCarForSale // ignore: cast_nullable_to_non_nullable
              as PostCarForSaleModel?,
      postSparePart: freezed == postSparePart
          ? _value.postSparePart
          : postSparePart // ignore: cast_nullable_to_non_nullable
              as PostCarForRent?,
      postModel: freezed == postModel
          ? _value.postModel
          : postModel // ignore: cast_nullable_to_non_nullable
              as PostSparePart?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PostUserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $PostUserModelCopyWith<$Res>(_value.user!, (value) {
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

  @override
  @pragma('vm:prefer-inline')
  $PostCarForSaleModelCopyWith<$Res>? get postCarForSale {
    if (_value.postCarForSale == null) {
      return null;
    }

    return $PostCarForSaleModelCopyWith<$Res>(_value.postCarForSale!, (value) {
      return _then(_value.copyWith(postCarForSale: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PostCarForRentCopyWith<$Res>? get postSparePart {
    if (_value.postSparePart == null) {
      return null;
    }

    return $PostCarForRentCopyWith<$Res>(_value.postSparePart!, (value) {
      return _then(_value.copyWith(postSparePart: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PostSparePartCopyWith<$Res>? get postModel {
    if (_value.postModel == null) {
      return null;
    }

    return $PostSparePartCopyWith<$Res>(_value.postModel!, (value) {
      return _then(_value.copyWith(postModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PostModelImplCopyWith<$Res>
    implements $PostModelCopyWith<$Res> {
  factory _$$PostModelImplCopyWith(
          _$PostModelImpl value, $Res Function(_$PostModelImpl) then) =
      __$$PostModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String content,
      int userId,
      PostStatus status,
      String? price,
      PostPerType per,
      int serviceTypeId,
      int serviceId,
      PostModelToLoad modelToLoad,
      DateTime createdAt,
      String? phoneNumber,
      String? address,
      String postedAgo,
      PostUserModel? user,
      PostServiceModel? service,
      PostServiceTypeModel serviceType,
      List<PostImageModel> images,
      PostCarForSaleModel? postCarForSale,
      PostCarForRent? postSparePart,
      PostSparePart? postModel});

  @override
  $PostUserModelCopyWith<$Res>? get user;
  @override
  $PostServiceModelCopyWith<$Res>? get service;
  @override
  $PostServiceTypeModelCopyWith<$Res> get serviceType;
  @override
  $PostCarForSaleModelCopyWith<$Res>? get postCarForSale;
  @override
  $PostCarForRentCopyWith<$Res>? get postSparePart;
  @override
  $PostSparePartCopyWith<$Res>? get postModel;
}

/// @nodoc
class __$$PostModelImplCopyWithImpl<$Res>
    extends _$PostModelCopyWithImpl<$Res, _$PostModelImpl>
    implements _$$PostModelImplCopyWith<$Res> {
  __$$PostModelImplCopyWithImpl(
      _$PostModelImpl _value, $Res Function(_$PostModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? userId = null,
    Object? status = null,
    Object? price = freezed,
    Object? per = null,
    Object? serviceTypeId = null,
    Object? serviceId = null,
    Object? modelToLoad = null,
    Object? createdAt = null,
    Object? phoneNumber = freezed,
    Object? address = freezed,
    Object? postedAgo = null,
    Object? user = freezed,
    Object? service = freezed,
    Object? serviceType = null,
    Object? images = null,
    Object? postCarForSale = freezed,
    Object? postSparePart = freezed,
    Object? postModel = freezed,
  }) {
    return _then(_$PostModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PostStatus,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as String?,
      per: null == per
          ? _value.per
          : per // ignore: cast_nullable_to_non_nullable
              as PostPerType,
      serviceTypeId: null == serviceTypeId
          ? _value.serviceTypeId
          : serviceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceId: null == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int,
      modelToLoad: null == modelToLoad
          ? _value.modelToLoad
          : modelToLoad // ignore: cast_nullable_to_non_nullable
              as PostModelToLoad,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as PostUserModel?,
      service: freezed == service
          ? _value.service
          : service // ignore: cast_nullable_to_non_nullable
              as PostServiceModel?,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as PostServiceTypeModel,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<PostImageModel>,
      postCarForSale: freezed == postCarForSale
          ? _value.postCarForSale
          : postCarForSale // ignore: cast_nullable_to_non_nullable
              as PostCarForSaleModel?,
      postSparePart: freezed == postSparePart
          ? _value.postSparePart
          : postSparePart // ignore: cast_nullable_to_non_nullable
              as PostCarForRent?,
      postModel: freezed == postModel
          ? _value.postModel
          : postModel // ignore: cast_nullable_to_non_nullable
              as PostSparePart?,
    ));
  }
}

/// @nodoc

@jsonSerializable
class _$PostModelImpl implements _PostModel {
  const _$PostModelImpl(
      {required this.id,
      required this.content,
      required this.userId,
      required this.status,
      required this.price,
      required this.per,
      required this.serviceTypeId,
      required this.serviceId,
      required this.modelToLoad,
      required this.createdAt,
      required this.phoneNumber,
      required this.address,
      required this.postedAgo,
      required this.user,
      required this.service,
      required this.serviceType,
      required final List<PostImageModel> images,
      required this.postCarForSale,
      required this.postSparePart,
      required this.postModel})
      : _images = images;

  factory _$PostModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostModelImplFromJson(json);

  @override
  final int id;
  @override
  final String content;
  @override
  final int userId;
  @override
  final PostStatus status;
  @override
  final String? price;
  @override
  final PostPerType per;
  @override
  final int serviceTypeId;
  @override
  final int serviceId;
  @override
  final PostModelToLoad modelToLoad;
  @override
  final DateTime createdAt;
  @override
  final String? phoneNumber;
  @override
  final String? address;
  @override
  final String postedAgo;
  @override
  final PostUserModel? user;
  @override
  final PostServiceModel? service;
  @override
  final PostServiceTypeModel serviceType;
  final List<PostImageModel> _images;
  @override
  List<PostImageModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  final PostCarForSaleModel? postCarForSale;
  @override
  final PostCarForRent? postSparePart;
  @override
  final PostSparePart? postModel;

  @override
  String toString() {
    return 'PostModel(id: $id, content: $content, userId: $userId, status: $status, price: $price, per: $per, serviceTypeId: $serviceTypeId, serviceId: $serviceId, modelToLoad: $modelToLoad, createdAt: $createdAt, phoneNumber: $phoneNumber, address: $address, postedAgo: $postedAgo, user: $user, service: $service, serviceType: $serviceType, images: $images, postCarForSale: $postCarForSale, postSparePart: $postSparePart, postModel: $postModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.per, per) || other.per == per) &&
            (identical(other.serviceTypeId, serviceTypeId) ||
                other.serviceTypeId == serviceTypeId) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.modelToLoad, modelToLoad) ||
                other.modelToLoad == modelToLoad) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.postedAgo, postedAgo) ||
                other.postedAgo == postedAgo) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.service, service) || other.service == service) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.postCarForSale, postCarForSale) ||
                other.postCarForSale == postCarForSale) &&
            (identical(other.postSparePart, postSparePart) ||
                other.postSparePart == postSparePart) &&
            (identical(other.postModel, postModel) ||
                other.postModel == postModel));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        content,
        userId,
        status,
        price,
        per,
        serviceTypeId,
        serviceId,
        modelToLoad,
        createdAt,
        phoneNumber,
        address,
        postedAgo,
        user,
        service,
        serviceType,
        const DeepCollectionEquality().hash(_images),
        postCarForSale,
        postSparePart,
        postModel
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostModelImplCopyWith<_$PostModelImpl> get copyWith =>
      __$$PostModelImplCopyWithImpl<_$PostModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostModelImplToJson(
      this,
    );
  }
}

abstract class _PostModel implements PostModel {
  const factory _PostModel(
      {required final int id,
      required final String content,
      required final int userId,
      required final PostStatus status,
      required final String? price,
      required final PostPerType per,
      required final int serviceTypeId,
      required final int serviceId,
      required final PostModelToLoad modelToLoad,
      required final DateTime createdAt,
      required final String? phoneNumber,
      required final String? address,
      required final String postedAgo,
      required final PostUserModel? user,
      required final PostServiceModel? service,
      required final PostServiceTypeModel serviceType,
      required final List<PostImageModel> images,
      required final PostCarForSaleModel? postCarForSale,
      required final PostCarForRent? postSparePart,
      required final PostSparePart? postModel}) = _$PostModelImpl;

  factory _PostModel.fromJson(Map<String, dynamic> json) =
      _$PostModelImpl.fromJson;

  @override
  int get id;
  @override
  String get content;
  @override
  int get userId;
  @override
  PostStatus get status;
  @override
  String? get price;
  @override
  PostPerType get per;
  @override
  int get serviceTypeId;
  @override
  int get serviceId;
  @override
  PostModelToLoad get modelToLoad;
  @override
  DateTime get createdAt;
  @override
  String? get phoneNumber;
  @override
  String? get address;
  @override
  String get postedAgo;
  @override
  PostUserModel? get user;
  @override
  PostServiceModel? get service;
  @override
  PostServiceTypeModel get serviceType;
  @override
  List<PostImageModel> get images;
  @override
  PostCarForSaleModel? get postCarForSale;
  @override
  PostCarForRent? get postSparePart;
  @override
  PostSparePart? get postModel;
  @override
  @JsonKey(ignore: true)
  _$$PostModelImplCopyWith<_$PostModelImpl> get copyWith =>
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
  String get phone => throw _privateConstructorUsedError;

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
  $Res call({int id, String name, UserType userType, String phone});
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
    Object? phone = null,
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
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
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
  $Res call({int id, String name, UserType userType, String phone});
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
    Object? phone = null,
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
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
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
  final String phone;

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
      required final String phone}) = _$PostUserModelImpl;

  factory _PostUserModel.fromJson(Map<String, dynamic> json) =
      _$PostUserModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  UserType get userType;
  @override
  String get phone;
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

PostCarForSaleModel _$PostCarForSaleModelFromJson(Map<String, dynamic> json) {
  return _PostCarForSaleModel.fromJson(json);
}

/// @nodoc
mixin _$PostCarForSaleModel {
  int get id => throw _privateConstructorUsedError;
  int get postId => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;
  int get modelId => throw _privateConstructorUsedError;
  String get year => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  String get distanceValue => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  PostBrandModel get brand => throw _privateConstructorUsedError;
  PostModelModel get model => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostCarForSaleModelCopyWith<PostCarForSaleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostCarForSaleModelCopyWith<$Res> {
  factory $PostCarForSaleModelCopyWith(
          PostCarForSaleModel value, $Res Function(PostCarForSaleModel) then) =
      _$PostCarForSaleModelCopyWithImpl<$Res, PostCarForSaleModel>;
  @useResult
  $Res call(
      {int id,
      int postId,
      int brandId,
      int modelId,
      String year,
      String color,
      String distanceValue,
      String unit,
      PostBrandModel brand,
      PostModelModel model});

  $PostBrandModelCopyWith<$Res> get brand;
  $PostModelModelCopyWith<$Res> get model;
}

/// @nodoc
class _$PostCarForSaleModelCopyWithImpl<$Res, $Val extends PostCarForSaleModel>
    implements $PostCarForSaleModelCopyWith<$Res> {
  _$PostCarForSaleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? postId = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? year = null,
    Object? color = null,
    Object? distanceValue = null,
    Object? unit = null,
    Object? brand = null,
    Object? model = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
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
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      distanceValue: null == distanceValue
          ? _value.distanceValue
          : distanceValue // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PostCarForSaleModelImplCopyWith<$Res>
    implements $PostCarForSaleModelCopyWith<$Res> {
  factory _$$PostCarForSaleModelImplCopyWith(_$PostCarForSaleModelImpl value,
          $Res Function(_$PostCarForSaleModelImpl) then) =
      __$$PostCarForSaleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int postId,
      int brandId,
      int modelId,
      String year,
      String color,
      String distanceValue,
      String unit,
      PostBrandModel brand,
      PostModelModel model});

  @override
  $PostBrandModelCopyWith<$Res> get brand;
  @override
  $PostModelModelCopyWith<$Res> get model;
}

/// @nodoc
class __$$PostCarForSaleModelImplCopyWithImpl<$Res>
    extends _$PostCarForSaleModelCopyWithImpl<$Res, _$PostCarForSaleModelImpl>
    implements _$$PostCarForSaleModelImplCopyWith<$Res> {
  __$$PostCarForSaleModelImplCopyWithImpl(_$PostCarForSaleModelImpl _value,
      $Res Function(_$PostCarForSaleModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? postId = null,
    Object? brandId = null,
    Object? modelId = null,
    Object? year = null,
    Object? color = null,
    Object? distanceValue = null,
    Object? unit = null,
    Object? brand = null,
    Object? model = null,
  }) {
    return _then(_$PostCarForSaleModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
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
              as String,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String,
      distanceValue: null == distanceValue
          ? _value.distanceValue
          : distanceValue // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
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
class _$PostCarForSaleModelImpl implements _PostCarForSaleModel {
  const _$PostCarForSaleModelImpl(
      {required this.id,
      required this.postId,
      required this.brandId,
      required this.modelId,
      required this.year,
      required this.color,
      required this.distanceValue,
      required this.unit,
      required this.brand,
      required this.model});

  factory _$PostCarForSaleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostCarForSaleModelImplFromJson(json);

  @override
  final int id;
  @override
  final int postId;
  @override
  final int brandId;
  @override
  final int modelId;
  @override
  final String year;
  @override
  final String color;
  @override
  final String distanceValue;
  @override
  final String unit;
  @override
  final PostBrandModel brand;
  @override
  final PostModelModel model;

  @override
  String toString() {
    return 'PostCarForSaleModel(id: $id, postId: $postId, brandId: $brandId, modelId: $modelId, year: $year, color: $color, distanceValue: $distanceValue, unit: $unit, brand: $brand, model: $model)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostCarForSaleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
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
  int get hashCode => Object.hash(runtimeType, id, postId, brandId, modelId,
      year, color, distanceValue, unit, brand, model);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PostCarForSaleModelImplCopyWith<_$PostCarForSaleModelImpl> get copyWith =>
      __$$PostCarForSaleModelImplCopyWithImpl<_$PostCarForSaleModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PostCarForSaleModelImplToJson(
      this,
    );
  }
}

abstract class _PostCarForSaleModel implements PostCarForSaleModel {
  const factory _PostCarForSaleModel(
      {required final int id,
      required final int postId,
      required final int brandId,
      required final int modelId,
      required final String year,
      required final String color,
      required final String distanceValue,
      required final String unit,
      required final PostBrandModel brand,
      required final PostModelModel model}) = _$PostCarForSaleModelImpl;

  factory _PostCarForSaleModel.fromJson(Map<String, dynamic> json) =
      _$PostCarForSaleModelImpl.fromJson;

  @override
  int get id;
  @override
  int get postId;
  @override
  int get brandId;
  @override
  int get modelId;
  @override
  String get year;
  @override
  String get color;
  @override
  String get distanceValue;
  @override
  String get unit;
  @override
  PostBrandModel get brand;
  @override
  PostModelModel get model;
  @override
  @JsonKey(ignore: true)
  _$$PostCarForSaleModelImplCopyWith<_$PostCarForSaleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PostCarForRent _$PostCarForRentFromJson(Map<String, dynamic> json) {
  return _PostCarForRent.fromJson(json);
}

/// @nodoc
mixin _$PostCarForRent {
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostCarForRentCopyWith<$Res> {
  factory $PostCarForRentCopyWith(
          PostCarForRent value, $Res Function(PostCarForRent) then) =
      _$PostCarForRentCopyWithImpl<$Res, PostCarForRent>;
}

/// @nodoc
class _$PostCarForRentCopyWithImpl<$Res, $Val extends PostCarForRent>
    implements $PostCarForRentCopyWith<$Res> {
  _$PostCarForRentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$PostCarForRentImplCopyWith<$Res> {
  factory _$$PostCarForRentImplCopyWith(_$PostCarForRentImpl value,
          $Res Function(_$PostCarForRentImpl) then) =
      __$$PostCarForRentImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PostCarForRentImplCopyWithImpl<$Res>
    extends _$PostCarForRentCopyWithImpl<$Res, _$PostCarForRentImpl>
    implements _$$PostCarForRentImplCopyWith<$Res> {
  __$$PostCarForRentImplCopyWithImpl(
      _$PostCarForRentImpl _value, $Res Function(_$PostCarForRentImpl) _then)
      : super(_value, _then);
}

/// @nodoc

@jsonSerializable
class _$PostCarForRentImpl implements _PostCarForRent {
  const _$PostCarForRentImpl();

  factory _$PostCarForRentImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostCarForRentImplFromJson(json);

  @override
  String toString() {
    return 'PostCarForRent()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PostCarForRentImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  Map<String, dynamic> toJson() {
    return _$$PostCarForRentImplToJson(
      this,
    );
  }
}

abstract class _PostCarForRent implements PostCarForRent {
  const factory _PostCarForRent() = _$PostCarForRentImpl;

  factory _PostCarForRent.fromJson(Map<String, dynamic> json) =
      _$PostCarForRentImpl.fromJson;
}

PostSparePart _$PostSparePartFromJson(Map<String, dynamic> json) {
  return _PostSparePart.fromJson(json);
}

/// @nodoc
mixin _$PostSparePart {
  int get id => throw _privateConstructorUsedError;
  int get postId => throw _privateConstructorUsedError;
  int get brandId => throw _privateConstructorUsedError;
  int get modelId => throw _privateConstructorUsedError;
  String get fromYear => throw _privateConstructorUsedError;
  String get toYear => throw _privateConstructorUsedError;
  PostBrandModel get brand => throw _privateConstructorUsedError;
  PostModelModel get model => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PostSparePartCopyWith<PostSparePart> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PostSparePartCopyWith<$Res> {
  factory $PostSparePartCopyWith(
          PostSparePart value, $Res Function(PostSparePart) then) =
      _$PostSparePartCopyWithImpl<$Res, PostSparePart>;
  @useResult
  $Res call(
      {int id,
      int postId,
      int brandId,
      int modelId,
      String fromYear,
      String toYear,
      PostBrandModel brand,
      PostModelModel model});

  $PostBrandModelCopyWith<$Res> get brand;
  $PostModelModelCopyWith<$Res> get model;
}

/// @nodoc
class _$PostSparePartCopyWithImpl<$Res, $Val extends PostSparePart>
    implements $PostSparePartCopyWith<$Res> {
  _$PostSparePartCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? postId = null,
    Object? brandId = null,
    Object? modelId = null,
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
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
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
    implements $PostSparePartCopyWith<$Res> {
  factory _$$PostSparePartImplCopyWith(
          _$PostSparePartImpl value, $Res Function(_$PostSparePartImpl) then) =
      __$$PostSparePartImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int postId,
      int brandId,
      int modelId,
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
    extends _$PostSparePartCopyWithImpl<$Res, _$PostSparePartImpl>
    implements _$$PostSparePartImplCopyWith<$Res> {
  __$$PostSparePartImplCopyWithImpl(
      _$PostSparePartImpl _value, $Res Function(_$PostSparePartImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? postId = null,
    Object? brandId = null,
    Object? modelId = null,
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
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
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
      required this.postId,
      required this.brandId,
      required this.modelId,
      required this.fromYear,
      required this.toYear,
      required this.brand,
      required this.model});

  factory _$PostSparePartImpl.fromJson(Map<String, dynamic> json) =>
      _$$PostSparePartImplFromJson(json);

  @override
  final int id;
  @override
  final int postId;
  @override
  final int brandId;
  @override
  final int modelId;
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
    return 'PostSparePart(id: $id, postId: $postId, brandId: $brandId, modelId: $modelId, fromYear: $fromYear, toYear: $toYear, brand: $brand, model: $model)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PostSparePartImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.brandId, brandId) || other.brandId == brandId) &&
            (identical(other.modelId, modelId) || other.modelId == modelId) &&
            (identical(other.fromYear, fromYear) ||
                other.fromYear == fromYear) &&
            (identical(other.toYear, toYear) || other.toYear == toYear) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.model, model) || other.model == model));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, postId, brandId, modelId,
      fromYear, toYear, brand, model);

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

abstract class _PostSparePart implements PostSparePart {
  const factory _PostSparePart(
      {required final int id,
      required final int postId,
      required final int brandId,
      required final int modelId,
      required final String fromYear,
      required final String toYear,
      required final PostBrandModel brand,
      required final PostModelModel model}) = _$PostSparePartImpl;

  factory _PostSparePart.fromJson(Map<String, dynamic> json) =
      _$PostSparePartImpl.fromJson;

  @override
  int get id;
  @override
  int get postId;
  @override
  int get brandId;
  @override
  int get modelId;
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
