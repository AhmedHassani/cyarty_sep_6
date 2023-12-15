import "dart:convert";

import "package:cyarty/model/response/city.dart";
import "package:flutter/foundation.dart";

class Governorate {
  int id;
  String name;
  List<City> cities;
  Governorate({
    required this.id,
    required this.name,
    required this.cities,
  });

  Governorate copyWith({
    int? id,
    String? name,
    List<City>? cities,
  }) {
    return Governorate(
      id: id ?? this.id,
      name: name ?? this.name,
      cities: cities ?? this.cities,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "cities": cities.map((x) => x.toMap()).toList(),
    };
  }

  factory Governorate.fromMap(Map<String, dynamic> map) {
    return Governorate(
      id: map["id"]?.toInt() ?? 0,
      name: map["name"] ?? "",
      cities: List<City>.from(map["cities"]?.map((x) => City.fromMap(x))),
    );
  }

  String toJson() => json.encode(toMap());

  factory Governorate.fromJson(String source) => Governorate.fromMap(json.decode(source));

  @override
  String toString() => "Governorate(id: $id, name: $name, cities: $cities)";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is Governorate &&
      other.id == id &&
      other.name == name &&
      listEquals(other.cities, cities);
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ cities.hashCode;
}
