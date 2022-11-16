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
  String? user_type;
  String? image_path;
  Service? service;
  LoggedUser([
    this.name,
    this.phone,
    this.user_type,
    this.image_path,
    this.service,
  ]);

  LoggedUser copyWith({
    String? name,
    String? phone,
    String? user_type,
    String? image_path,
    Service? service,
  }) {
    return LoggedUser(
      name ?? this.name,
      phone ?? this.phone,
      user_type ?? this.user_type,
      image_path ?? this.image_path,
      service ?? this.service,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'user_type': user_type,
      'image_path': image_path,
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
    return 'LoggedUser(name: $name, phone: $phone, user_type: $user_type, image_path: $image_path, service: $service)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is LoggedUser &&
        other.name == name &&
        other.phone == phone &&
        other.user_type == user_type &&
        other.image_path == image_path &&
        other.service == service;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        phone.hashCode ^
        user_type.hashCode ^
        image_path.hashCode ^
        service.hashCode;
  }
}
