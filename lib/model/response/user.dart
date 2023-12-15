import "dart:convert";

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
  final String imagePath;
  UserServiceType({
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
  });

  UserServiceType copyWith({
    int? id,
    String? name,
    String? description,
    String? imagePath,
  }) {
    return UserServiceType(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "image_path": imagePath,
    };
  }

  factory UserServiceType.fromMap(Map<String, dynamic> map) {
    return UserServiceType(
      id: map["id"]?.toInt() ?? 0,
      name: map["name"] ?? "",
      description: map["description"] ?? "",
      imagePath: map["image_path"] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory UserServiceType.fromJson(String source) =>
      UserServiceType.fromMap(json.decode(source));

  @override
  String toString() {
    return "ServiceType(id: $id, name: $name, description: $description, image_path: $imagePath)";
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserServiceType &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.imagePath == imagePath;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        imagePath.hashCode;
  }
}

class User {
  int? id;
  String? token;
  String? name;
  String? type;
  String? phone;
  String? email;
  String? storagePrefix;
  List? images;
  UserServiceType? serviceType;

  Map<String, dynamic>? service;
  User([
    this.id,
    this.token,
    this.name,
    this.type,
    this.phone,
    this.email,
    this.storagePrefix,
    this.images,
    this.service,
    this.serviceType,
  ]);

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "token": token,
      "name": name,
      "type": type,
      "phone": phone,
      "email": email,
      "storage_prefix": storagePrefix,
      "images": images,
      "service": service,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
        map["id"]?.toInt(),
        map["token"],
        map["name"],
        map["type"],
        map["phone"],
        map["email"],
        map["storage_prefix"],
        map["images"] ?? [],
        map["service"],
        map["service_type"] != null
            ? UserServiceType.fromMap(map["service_type"])
            : null,);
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
        other.storagePrefix == storagePrefix &&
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
        storagePrefix.hashCode ^
        images.hashCode ^
        service.hashCode;
  }
}
