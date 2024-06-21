// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostCarForSaleModelImpl _$$PostCarForSaleModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostCarForSaleModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostCarForSaleModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String?),
          address: $checkedConvert('address', (v) => v as String?),
          postedAgo: $checkedConvert('posted_ago', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          images: $checkedConvert(
              'images',
              (v) => (v as List<dynamic>)
                  .map(
                      (e) => PostImageModel.fromJson(e as Map<String, dynamic>))
                  .toList()),
          user: $checkedConvert(
              'user', (v) => PostUserModel.fromJson(v as Map<String, dynamic>)),
          postCarForSale: $checkedConvert('post_car_for_sale',
              (v) => PostCarForSaleData.fromJson(v as Map<String, dynamic>)),
          price: $checkedConvert('price', (v) => _priceFromJson(v)),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : PostServiceModel.fromJson(v as Map<String, dynamic>)),
          serviceType: $checkedConvert('service_type',
              (v) => PostServiceTypeModel.fromJson(v as Map<String, dynamic>)),
          $type: $checkedConvert('model_to_load', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'postedAgo': 'posted_ago',
        'postCarForSale': 'post_car_for_sale',
        'serviceType': 'service_type',
        r'$type': 'model_to_load'
      },
    );

Map<String, dynamic> _$$PostCarForSaleModelImplToJson(
        _$PostCarForSaleModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'posted_ago': instance.postedAgo,
      'content': instance.content,
      'images': instance.images.map((e) => e.toJson()).toList(),
      'user': instance.user.toJson(),
      'post_car_for_sale': instance.postCarForSale.toJson(),
      'price': instance.price,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'service': instance.service?.toJson(),
      'service_type': instance.serviceType.toJson(),
      'model_to_load': instance.$type,
    };

const _$CarPerUnitEnumMap = {
  CarPerUnit.otp: 'otp',
  CarPerUnit.hour: 'hour',
  CarPerUnit.day: 'day',
  CarPerUnit.week: 'week',
  CarPerUnit.month: 'month',
  CarPerUnit.year: 'year',
};

_$PostCarForRentalModelImpl _$$PostCarForRentalModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostCarForRentalModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostCarForRentalModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String?),
          address: $checkedConvert('address', (v) => v as String?),
          postedAgo: $checkedConvert('posted_ago', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          images: $checkedConvert(
              'images',
              (v) => (v as List<dynamic>)
                  .map(
                      (e) => PostImageModel.fromJson(e as Map<String, dynamic>))
                  .toList()),
          user: $checkedConvert(
              'user', (v) => PostUserModel.fromJson(v as Map<String, dynamic>)),
          postCarForRental: $checkedConvert(
              'post_car_for_rental',
              (v) => v == null
                  ? null
                  : PostCarForRentalData.fromJson(v as Map<String, dynamic>)),
          price: $checkedConvert('price', (v) => _priceFromJson(v)),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : PostServiceModel.fromJson(v as Map<String, dynamic>)),
          serviceType: $checkedConvert('service_type',
              (v) => PostServiceTypeModel.fromJson(v as Map<String, dynamic>)),
          $type: $checkedConvert('model_to_load', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'postedAgo': 'posted_ago',
        'postCarForRental': 'post_car_for_rental',
        'serviceType': 'service_type',
        r'$type': 'model_to_load'
      },
    );

Map<String, dynamic> _$$PostCarForRentalModelImplToJson(
        _$PostCarForRentalModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'posted_ago': instance.postedAgo,
      'content': instance.content,
      'images': instance.images.map((e) => e.toJson()).toList(),
      'user': instance.user.toJson(),
      'post_car_for_rental': instance.postCarForRental?.toJson(),
      'price': instance.price,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'service': instance.service?.toJson(),
      'service_type': instance.serviceType.toJson(),
      'model_to_load': instance.$type,
    };

_$PostSparePartModelImpl _$$PostSparePartModelImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostSparePartModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostSparePartModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String?),
          address: $checkedConvert('address', (v) => v as String?),
          postedAgo: $checkedConvert('posted_ago', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          images: $checkedConvert(
              'images',
              (v) => (v as List<dynamic>)
                  .map(
                      (e) => PostImageModel.fromJson(e as Map<String, dynamic>))
                  .toList()),
          user: $checkedConvert(
              'user', (v) => PostUserModel.fromJson(v as Map<String, dynamic>)),
          postSparePart: $checkedConvert('post_spare_part',
              (v) => PostSparePartsData.fromJson(v as Map<String, dynamic>)),
          price: $checkedConvert('price', (v) => _priceFromJson(v)),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : PostServiceModel.fromJson(v as Map<String, dynamic>)),
          serviceType: $checkedConvert('service_type',
              (v) => PostServiceTypeModel.fromJson(v as Map<String, dynamic>)),
          $type: $checkedConvert('model_to_load', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'postedAgo': 'posted_ago',
        'postSparePart': 'post_spare_part',
        'serviceType': 'service_type',
        r'$type': 'model_to_load'
      },
    );

Map<String, dynamic> _$$PostSparePartModelImplToJson(
        _$PostSparePartModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'posted_ago': instance.postedAgo,
      'content': instance.content,
      'images': instance.images.map((e) => e.toJson()).toList(),
      'user': instance.user.toJson(),
      'post_spare_part': instance.postSparePart.toJson(),
      'price': instance.price,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'service': instance.service?.toJson(),
      'service_type': instance.serviceType.toJson(),
      'model_to_load': instance.$type,
    };

_$PostOtherModelImpl _$$PostOtherModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostOtherModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostOtherModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          phoneNumber: $checkedConvert('phone_number', (v) => v as String?),
          address: $checkedConvert('address', (v) => v as String?),
          postedAgo: $checkedConvert('posted_ago', (v) => v as String),
          content: $checkedConvert('content', (v) => v as String),
          images: $checkedConvert(
              'images',
              (v) => (v as List<dynamic>)
                  .map(
                      (e) => PostImageModel.fromJson(e as Map<String, dynamic>))
                  .toList()),
          user: $checkedConvert(
              'user', (v) => PostUserModel.fromJson(v as Map<String, dynamic>)),
          price: $checkedConvert('price', (v) => _priceFromJson(v)),
          per: $checkedConvert(
              'per', (v) => $enumDecode(_$CarPerUnitEnumMap, v)),
          service: $checkedConvert(
              'service',
              (v) => v == null
                  ? null
                  : PostServiceModel.fromJson(v as Map<String, dynamic>)),
          serviceType: $checkedConvert('service_type',
              (v) => PostServiceTypeModel.fromJson(v as Map<String, dynamic>)),
          $type: $checkedConvert('model_to_load', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'phoneNumber': 'phone_number',
        'postedAgo': 'posted_ago',
        'serviceType': 'service_type',
        r'$type': 'model_to_load'
      },
    );

Map<String, dynamic> _$$PostOtherModelImplToJson(
        _$PostOtherModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phone_number': instance.phoneNumber,
      'address': instance.address,
      'posted_ago': instance.postedAgo,
      'content': instance.content,
      'images': instance.images.map((e) => e.toJson()).toList(),
      'user': instance.user.toJson(),
      'price': instance.price,
      'per': _$CarPerUnitEnumMap[instance.per]!,
      'service': instance.service?.toJson(),
      'service_type': instance.serviceType.toJson(),
      'model_to_load': instance.$type,
    };

_$PostUserModelImpl _$$PostUserModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostUserModelImpl',
      json,
      ($checkedConvert) {
        final val = _$PostUserModelImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          userType: $checkedConvert(
              'user_type', (v) => $enumDecode(_$UserTypeEnumMap, v)),
          phone: $checkedConvert('phone', (v) => v as String?),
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
          id: $checkedConvert('id', (v) => (v as num).toInt()),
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
          id: $checkedConvert('id', (v) => (v as num).toInt()),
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
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          imagePath: $checkedConvert('image_path', (v) => v as String),
          postId: $checkedConvert('post_id', (v) => (v as num).toInt()),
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
          id: $checkedConvert('id', (v) => (v as num).toInt()),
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
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          brandId: $checkedConvert('brand_id', (v) => (v as num).toInt()),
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

_$PostCarForSaleDataImpl _$$PostCarForSaleDataImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostCarForSaleDataImpl',
      json,
      ($checkedConvert) {
        final val = _$PostCarForSaleDataImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          year: $checkedConvert('year', (v) => v as String),
          color: $checkedConvert('color', (v) => v as String),
          distanceValue: $checkedConvert('distance_value', (v) => v as String?),
          unit: $checkedConvert(
              'unit', (v) => $enumDecode(_$CarDistanceUnitEnumMap, v)),
          brand: $checkedConvert('brand',
              (v) => PostBrandModel.fromJson(v as Map<String, dynamic>)),
          model: $checkedConvert('model',
              (v) => PostModelModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'distanceValue': 'distance_value'},
    );

Map<String, dynamic> _$$PostCarForSaleDataImplToJson(
        _$PostCarForSaleDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'year': instance.year,
      'color': instance.color,
      'distance_value': instance.distanceValue,
      'unit': _$CarDistanceUnitEnumMap[instance.unit]!,
      'brand': instance.brand.toJson(),
      'model': instance.model.toJson(),
    };

const _$CarDistanceUnitEnumMap = {
  CarDistanceUnit.km: 'km',
  CarDistanceUnit.mi: 'mi',
};

_$PostCarForRentalDataImpl _$$PostCarForRentalDataImplFromJson(
        Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostCarForRentalDataImpl',
      json,
      ($checkedConvert) {
        final val = _$PostCarForRentalDataImpl();
        return val;
      },
    );

Map<String, dynamic> _$$PostCarForRentalDataImplToJson(
        _$PostCarForRentalDataImpl instance) =>
    <String, dynamic>{};

_$PostSparePartImpl _$$PostSparePartImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$PostSparePartImpl',
      json,
      ($checkedConvert) {
        final val = _$PostSparePartImpl(
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          fromYear: $checkedConvert('from_year', (v) => v as String),
          toYear: $checkedConvert('to_year', (v) => v as String),
          brand: $checkedConvert('brand',
              (v) => PostBrandModel.fromJson(v as Map<String, dynamic>)),
          model: $checkedConvert('model',
              (v) => PostModelModel.fromJson(v as Map<String, dynamic>)),
        );
        return val;
      },
      fieldKeyMap: const {'fromYear': 'from_year', 'toYear': 'to_year'},
    );

Map<String, dynamic> _$$PostSparePartImplToJson(_$PostSparePartImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from_year': instance.fromYear,
      'to_year': instance.toYear,
      'brand': instance.brand.toJson(),
      'model': instance.model.toJson(),
    };
