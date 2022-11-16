import 'dart:convert';

class ServiceType {

  int id;
  String name;
  ServiceType({
    required this.id,
    required this.name,
  });

  ServiceType copyWith({
    int? id,
    String? name,
  }) {
    return ServiceType(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  factory ServiceType.fromMap(Map<String, dynamic> map) {
    return ServiceType(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory ServiceType.fromJson(String source) => ServiceType.fromMap(json.decode(source));

  @override
  String toString() => 'ServiceType(id: $id, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is ServiceType &&
      other.id == id &&
      other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
