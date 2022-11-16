import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:cyarty/model/response/city_model.dart';
import 'package:cyarty/model/response/governate.dart';
import 'package:cyarty/model/response/image.dart';
import 'package:cyarty/model/response/images.dart';
import 'package:cyarty/model/response/service_type.dart';

class Services {
  int id;
  String name;
  String? address;
  String phone;
  String? description;
  ServiceType service_type;
  List<Image> images;
  GovernateModel governorate;
  CityModel city;
  Services({
    required this.id,
    required this.name,
    this.address,
    required this.phone,
    this.description,
    required this.service_type,
    required this.images,
    required this.governorate,
    required this.city,
  });




  factory Services.fromMap(Map<String, dynamic> map) {
    return Services(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      address: map['address'],
      phone: map['phone'] ?? '',
      description: map['description'],
      service_type: ServiceType.fromMap(map['service_type']),
      images: List<Image>.from(map['images']?.map((x) => Image.fromMap(x))),
      governorate: GovernateModel.fromMap(map['governorate']),
      city: CityModel.fromMap(map['city']),
    );
  }


  factory Services.fromJson(String source) =>
      Services.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Services(id: $id, address: $address, phone: $phone, description: $description, service_type: $service_type, images: $images, governorate: $governorate, city: $city)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Services &&
        other.id == id &&
        other.address == address &&
        other.phone == phone &&
        other.description == description &&
        other.service_type == service_type &&
        listEquals(other.images, images) &&
        other.governorate == governorate &&
        other.city == city;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        address.hashCode ^
        phone.hashCode ^
        description.hashCode ^
        service_type.hashCode ^
        images.hashCode ^
        governorate.hashCode ^
        city.hashCode;
  }
}
