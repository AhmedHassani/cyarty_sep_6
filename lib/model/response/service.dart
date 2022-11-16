import 'dart:convert';

// "id": 15,
// "name": "hubby",
// "address": null,
// "phone": "07716620790",
// "governorate_id": 1,
// "city_id": 1,
// "user_id": 27,
// "service_type_id": 1,
// "description": null,
// "created_at": "2022-11-11T16:00:51.000000Z",
// "updated_at": "2022-11-12T11:24:09.000000Z"
class Service {
  int? id;
  String? name;
  String? address;
  String? phone;
  int? governorate_id;
  int? city_id;
  int? user_id;
  int? service_type_id;
  String? description;
  Service([
    this.id,
    this.name,
    this.address,
    this.phone,
    this.governorate_id,
    this.city_id,
    this.user_id,
    this.service_type_id,
    this.description,
  ]);

  

  Service copyWith({
    int? id,
    String? name,
    String? address,
    String? phone,
    int? governorate_id,
    int? city_id,
    int? user_id,
    int? service_type_id,
    String? description,
  }) {
    return Service(
      id ?? this.id,
      name ?? this.name,
      address ?? this.address,
      phone ?? this.phone,
      governorate_id ?? this.governorate_id,
      city_id ?? this.city_id,
      user_id ?? this.user_id,
      service_type_id ?? this.service_type_id,
      description ?? this.description,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'phone': phone,
      'governorate_id': governorate_id,
      'city_id': city_id,
      'user_id': user_id,
      'service_type_id': service_type_id,
      'description': description,
    };
  }

  factory Service.fromMap(Map<String, dynamic> map) {
    return Service(
      map['id']?.toInt(),
      map['name'],
      map['address'],
      map['phone'],
      map['governorate_id']?.toInt(),
      map['city_id']?.toInt(),
      map['user_id']?.toInt(),
      map['service_type_id']?.toInt(),
      map['description'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Service.fromJson(String source) => Service.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Service(id: $id, name: $name, address: $address, phone: $phone, governorate_id: $governorate_id, city_id: $city_id, user_id: $user_id, service_type_id: $service_type_id, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is Service &&
      other.id == id &&
      other.name == name &&
      other.address == address &&
      other.phone == phone &&
      other.governorate_id == governorate_id &&
      other.city_id == city_id &&
      other.user_id == user_id &&
      other.service_type_id == service_type_id &&
      other.description == description;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      address.hashCode ^
      phone.hashCode ^
      governorate_id.hashCode ^
      city_id.hashCode ^
      user_id.hashCode ^
      service_type_id.hashCode ^
      description.hashCode;
  }
}
