import 'dart:convert';

class City {
  int id;
  String name;
  int governorate_id;
  City({
    required this.id,
    required this.name,
    required this.governorate_id,
  });

  City copyWith({
    int? id,
    String? name,
    int? governorate_id,
  }) {
    return City(
      id: id ?? this.id,
      name: name ?? this.name,
      governorate_id: governorate_id ?? this.governorate_id,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'governorate_id': governorate_id,
    };
  }

  factory City.fromMap(Map<String, dynamic> map) {
    return City(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      governorate_id: map['governorate_id']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory City.fromJson(String source) => City.fromMap(json.decode(source));

  @override
  String toString() => 'City(id: $id, name: $name, governorate_id: $governorate_id)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is City &&
      other.id == id &&
      other.name == name &&
      other.governorate_id == governorate_id;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ governorate_id.hashCode;
}
