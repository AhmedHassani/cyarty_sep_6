//  "id": 27,
//     "name": "ahmed",
//     "email": null,
//     "phone": "+9647715167765",
//     "user_type": "vendor",
//     "email_verified_at": "2022-11-11T10:30:19.000000Z",
//     "image_path": null,
import 'dart:convert';

import 'package:cyarty/model/response/service.dart';

class LoggedUser {
  String? name;
  String? phone;
  String? userType;
  String? imagePath;
  Service? service;
  LoggedUser([
    this.name,
    this.phone,
    this.userType,
    this.imagePath,
    this.service,
  ]);

  LoggedUser copyWith({
    String? name,
    String? phone,
    String? userType,
    String? imagePath,
    Service? service,
  }) {
    return LoggedUser(
      name ?? this.name,
      phone ?? this.phone,
      userType ?? this.userType,
      imagePath ?? this.imagePath,
      service ?? this.service,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'user_type': userType,
      'image_path': imagePath,
      'service': service?.toMap(),
    };
  }

  factory LoggedUser.fromMap(Map<String, dynamic> map) {
    return LoggedUser(
      map['name'],
      map['phone'],
      map['user_type'],
      map['image_path'],
      map['service'] != null ? Service.fromMap(map['service']) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoggedUser.fromJson(String source) =>
      LoggedUser.fromMap(json.decode(source));

  @override
  String toString() {
    return 'LoggedUser(name: $name, phone: $phone, user_type: $userType, image_path: $imagePath, service: $service)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is LoggedUser &&
        other.name == name &&
        other.phone == phone &&
        other.userType == userType &&
        other.imagePath == imagePath &&
        other.service == service;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        phone.hashCode ^
        userType.hashCode ^
        imagePath.hashCode ^
        service.hashCode;
  }
}
