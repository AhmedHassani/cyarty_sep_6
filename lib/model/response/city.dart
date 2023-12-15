import "dart:convert";

class City {
  int id;
  String name;
  int governorateID;
  City({
    required this.id,
    required this.name,
    required this.governorateID,
  });

  City copyWith({
    int? id,
    String? name,
    int? governorateID,
  }) {
    return City(
      id: id ?? this.id,
      name: name ?? this.name,
      governorateID: governorateID ?? this.governorateID,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "governorate_id": governorateID,
    };
  }

  factory City.fromMap(Map<String, dynamic> map) {
    return City(
      id: map["id"]?.toInt() ?? 0,
      name: map["name"] ?? "",
      governorateID: map["governorate_id"]?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory City.fromJson(String source) => City.fromMap(json.decode(source));

  @override
  String toString() =>
      "City(id: $id, name: $name, governorate_id: $governorateID)";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is City &&
        other.id == id &&
        other.name == name &&
        other.governorateID == governorateID;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ governorateID.hashCode;
}
