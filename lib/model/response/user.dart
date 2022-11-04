import 'dart:convert';

class User {
  int? id;
  String? token;
  String? name;
  String? type;
  String? phone;
  String? email;
  String? storage_prefix;
  List? images;
  String? service_type;
  String? service;
  User([
    this.id,
    this.token,
    this.name,
    this.type,
    this.phone,
    this.email,
    this.storage_prefix,
    this.images,
    this.service_type,
    this.service,
  ]);

  User copyWith({
    int? id,
    String? token,
    String? name,
    String? type,
    String? phone,
    String? email,
    String? storage_prefix,
    List? images,
    String? service_type,
    String? service,
  }) {
    return User(
      id ?? this.id,
      token ?? this.token,
      name ?? this.name,
      type ?? this.type,
      phone ?? this.phone,
      email ?? this.email,
      storage_prefix ?? this.storage_prefix,
      images ?? this.images,
      service_type ?? this.service_type,
      service ?? this.service,
    );
  }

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
      'service_type': service_type,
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
      map['service_type'],
      map['service'],
    );
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(json.decode(source));

  @override
  String toString() {
    return 'User(id: $id, token: $token, name: $name, type: $type, phone: $phone, email: $email, storage_prefix: $storage_prefix, images: $images, service_type: $service_type, service: $service)';
  }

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
        other.service_type == service_type &&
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
        service_type.hashCode ^
        service.hashCode;
  }
}
