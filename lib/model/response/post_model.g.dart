// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostModelImpl _$$PostModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          content: $checkedConvert('content', (v) => v as String),
          userId: $checkedConvert('user_id', (v) => v as int),
          status: $checkedConvert(
              'status', (v) => $enumDecode(_$PostStatusEnumMap, v)),
          price: $checkedConvert('price', (v) => v as String?),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$PostPerTypeEnumMap, v)),
          serviceTypeId: $checkedConvert('service_type_id', (v) => v as int),
          serviceId: $checkedConvert('service_id', (v) => v as int),
          modelToLoad: $checkedConvert(
              'model_to_load', (v) => $enumDecode(_$PostModelToLoadEnumMap, v)),
          createdAt:
              $checkedConvert('created_at', (v) => DateTime.parse(v as String)),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String?),
          address: $checkedConvert('address', (v) => v as String?),
          postedAgo: $checkedConvert('posted_ago', (v) => v as String),
          user: $checkedConvert(
              'user',
              (v) => v == null
                  ? null
                  : PostUserModel.fromJson(v as Map<String, dynamic>)),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : PostServiceModel.fromJson(v as Map<String, dynamic>)),
          serviceType: $checkedConvert('service_type',
              (v) => PostServiceTypeModel.fromJson(v as Map<String, dynamic>)),
          images: $checkedConvert(
              'images',
              (v) => (v as List<dynamic>)
                  .map(
                      (e) => PostImageModel.fromJson(e as Map<String, dynamic>))
                  .toList()),
          postCarForSale: $checkedConvert(
              'post_car_for_sale',
              (v) => v == null
                  ? null
                  : PostCarForSaleModel.fromJson(v as Map<String, dynamic>)),
          postSparePart: $checkedConvert(
              'post_spare_part',
              (v) => v == null
                  ? null
                  : PostCarForRent.fromJson(v as Map<String, dynamic>)),
          postModel: $checkedConvert(
              'post_model',
              (v) => v == null
                  ? null
                  : PostSparePart.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {
        'userId': 'user_id',
        'serviceTypeId': 'service_type_id',
        'serviceId': 'service_id',
        'modelToLoad': 'model_to_load',
        'createdAt': 'created_at',
        'phoneNumber': 'phone_number',
        'postedAgo': 'posted_ago',
        'serviceType': 'service_type',
        'postCarForSale': 'post_car_for_sale',
        'postSparePart': 'post_spare_part',
        'postModel': 'post_model'
      },
    );

Map<String, dynamic> _$$PostModelImplToJson(_$PostModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'user_id': instance.userId,
      'status': _$PostStatusEnumMap[instance.status]!,
      'price': instance.price,
      'per': _$PostPerTypeEnumMap[instance.per]!,
      'service_type_id': instance.serviceTypeId,
      'service_id': instance.serviceId,
      'model_to_load': _$PostModelToLoadEnumMap[instance.modelToLoad]!,
      'created_at': instance.createdAt.toIso8601String(),
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'posted_ago': instance.postedAgo,
      'user': instance.user?.toJson(),
      'service': instance.service?.toJson(),
      'service_type': instance.serviceType.toJson(),
      'images': instance.images.map((e) => e.toJson()).toList(),
      'post_car_for_sale': instance.postCarForSale?.toJson(),
      'post_spare_part': instance.postSparePart?.toJson(),
      'post_model': instance.postModel?.toJson(),
    };

const _$PostStatusEnumMap = {
  PostStatus.published: 'published',
};

const _$PostPerTypeEnumMap = {
  PostPerType.otp: 'otp',
};

const _$PostModelToLoadEnumMap = {
  PostModelToLoad.postCarForSale: 'postCarForSale',
  PostModelToLoad.postCarForRent: 'postCarForRent',
  PostModelToLoad.postSparePart: 'postSparePart',
};

_$PostUserModelImpl _$$PostUserModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostUserModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostUserModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          userType: $checkedConvert(
              'user_type', (v) => $enumDecode(_$UserTypeEnumMap, v)),
          phone: $checkedConvert('phone', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {'userType': 'user_type'},
    );

Map<String, dynamic> _$$PostUserModelImplToJson(_$PostUserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'user_type': instance.userType.toJson(),
      'phone': instance.phone,
    };

const _$UserTypeEnumMap = {
  UserType.customer: 'customer',
  UserType.vendor: 'vendor',
};

_$PostServiceModelImpl _$$PostServiceModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostServiceModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostServiceModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          address: $checkedConvert('address', (v) => v as String?),
        );
        return val;
      },
    );

Map<String, dynamic> _$$PostServiceModelImplToJson(
        _$PostServiceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
    };

_$PostServiceTypeModelImpl _$$PostServiceTypeModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostServiceTypeModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostServiceTypeModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$PostServiceTypeModelImplToJson(
        _$PostServiceTypeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$PostImageModelImpl _$$PostImageModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostImageModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostImageModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          imagePath: $checkedConvert('image_path', (v) => v as String),
          postId: $checkedConvert('post_id', (v) => v as int),
        );
        return val;
      },
      fieldKeyMap: const {'imagePath': 'image_path', 'postId': 'post_id'},
    );

Map<String, dynamic> _$$PostImageModelImplToJson(
        _$PostImageModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image_path': instance.imagePath,
      'post_id': instance.postId,
    };

_$PostBrandModelImpl _$$PostBrandModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostBrandModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostBrandModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
    );

Map<String, dynamic> _$$PostBrandModelImplToJson(
        _$PostBrandModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_$PostModelModelImpl _$$PostModelModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostModelModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostModelModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          name: $checkedConvert('name', (v) => v as String),
          brandId: $checkedConvert('brand_id', (v) => v as int),
        );
        return val;
      },
      fieldKeyMap: const {'brandId': 'brand_id'},
    );

Map<String, dynamic> _$$PostModelModelImplToJson(
        _$PostModelModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brand_id': instance.brandId,
    };

_$PostCarForSaleModelImpl _$$PostCarForSaleModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostCarForSaleModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostCarForSaleModelImpl(
          id: $checkedConvert('id', (v) => v as int),
          postId: $checkedConvert('post_id', (v) => v as int),
          brandId: $checkedConvert('brand_id', (v) => v as int),
          modelId: $checkedConvert('model_id', (v) => v as int),
          year: $checkedConvert('year', (v) => v as String),
          color: $checkedConvert('color', (v) => v as String),
          distanceValue: $checkedConvert('distance_value', (v) => v as String),
          unit: $checkedConvert('unit', (v) => v as String),
          brand: $checkedConvert('brand',
              (v) => PostBrandModel.fromJson(v as Map<String, dynamic>)),
          model: $checkedConvert('model',
              (v) => PostModelModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {
        'postId': 'post_id',
        'brandId': 'brand_id',
        'modelId': 'model_id',
        'distanceValue': 'distance_value'
      },
    );

Map<String, dynamic> _$$PostCarForSaleModelImplToJson(
        _$PostCarForSaleModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'post_id': instance.postId,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'year': instance.year,
      'color': instance.color,
      'distance_value': instance.distanceValue,
      'unit': instance.unit,
      'brand': instance.brand.toJson(),
      'model': instance.model.toJson(),
    };

_$PostCarForRentImpl _$$PostCarForRentImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostCarForRentImpl',
      json,
      ($checkedConvert) {
        final val = _$PostCarForRentImpl();
        return val;
      },
    );

Map<String, dynamic> _$$PostCarForRentImplToJson(
        _$PostCarForRentImpl instance) =>
    <String, dynamic>{};

_$PostSparePartImpl _$$PostSparePartImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostSparePartImpl',
      json,
      ($checkedConvert) {
        final val = _$PostSparePartImpl(
          id: $checkedConvert('id', (v) => v as int),
          postId: $checkedConvert('post_id', (v) => v as int),
          brandId: $checkedConvert('brand_id', (v) => v as int),
          modelId: $checkedConvert('model_id', (v) => v as int),
          fromYear: $checkedConvert('from_year', (v) => v as String),
          toYear: $checkedConvert('to_year', (v) => v as String),
          brand: $checkedConvert('brand',
              (v) => PostBrandModel.fromJson(v as Map<String, dynamic>)),
          model: $checkedConvert('model',
              (v) => PostModelModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {
        'postId': 'post_id',
        'brandId': 'brand_id',
        'modelId': 'model_id',
        'fromYear': 'from_year',
        'toYear': 'to_year'
      },
    );

Map<String, dynamic> _$$PostSparePartImplToJson(_$PostSparePartImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'post_id': instance.postId,
      'brand_id': instance.brandId,
      'model_id': instance.modelId,
      'from_year': instance.fromYear,
      'to_year': instance.toYear,
      'brand': instance.brand.toJson(),
      'model': instance.model.toJson(),
    };
