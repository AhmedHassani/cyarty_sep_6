import 'dart:convert';

import 'package:flutter/foundation.dart';

// "service_type": {
//     "id": 2,
//     "name": "Cars Rental",
//     "description": "For Rental",
//     "image_path": "cars_rental.jpg",
//     "created_at": null,
//     "updated_at": null,
//     "pivot": {
//         "user_id": 2,
//         "service_id": 2
//     }
// },
class UserServiceType {
  final int id;
  final String name;
  final String description;
  final String image_path;
  UserServiceType({
    required this.id,
    required this.name,
    required this.description,
    required this.image_path,
  });

  UserServiceType copyWith({
    int? id,
    String? name,
    String? description,
    String? image_path,
  }) {
    return UserServiceType(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      image_path: image_path ?? this.image_path,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_path': image_path,
    };
  }

  factory UserServiceType.fromMap(Map<String, dynamic> map) {
    return UserServiceType(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      image_path: map['image_path'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory UserServiceType.fromJson(String source) =>
      UserServiceType.fromMap(json.decode(source));

  @override
  String toString() {
    return 'ServiceType(id: $id, name: $name, description: $description, image_path: $image_path)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserServiceType &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.image_path == image_path;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        image_path.hashCode;
  }
}

class User {
  int? id;
  String? token;
  String? name;
  String? type;
  String? phone;
  String? email;
  String? storage_prefix;
  List? images;
  UserServiceType? serviceType;

  Map<String, dynamic>? service;
  User(
      [this.id,
      this.token,
      this.name,
      this.type,
      this.phone,
      this.email,
      this.storage_prefix,
      this.images,
      this.service,
      this.serviceType]);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'token': token,
      'name': name,
      'type': type,
      'phone': phone,
      'email': email,
      'storage_prefix': storage_prefix,
      'images': images,
      'service': service,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
        map['id']?.toInt(),
        map['token'],
        map['name'],
        map['type'],
        map['phone'],
        map['email'],
        map['storage_prefix'],
        map['images'] != null ? map['images'] : [],
        map['service'] != null ? map['service'] : null,
        map['service_type'] != null
            ? UserServiceType.fromMap(map['service_type'])
            : null);
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(json.decode(source));

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User &&
        other.id == id &&
        other.token == token &&
        other.name == name &&
        other.type == type &&
        other.phone == phone &&
        other.email == email &&
        other.storage_prefix == storage_prefix &&
        other.images == images &&
        other.service == service;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        token.hashCode ^
        name.hashCode ^
        type.hashCode ^
        phone.hashCode ^
        email.hashCode ^
        storage_prefix.hashCode ^
        images.hashCode ^
        service.hashCode;
  }
}
