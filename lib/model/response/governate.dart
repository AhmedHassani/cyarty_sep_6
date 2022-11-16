import 'dart:convert';


class GovernateModel {
  int id;
  String name; 
  GovernateModel({
    required this.id,
    required this.name,
  });

  GovernateModel copyWith({
    int? id,
    String? name,
  }) {
    return GovernateModel(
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

  factory GovernateModel.fromMap(Map<String, dynamic> map) {
    return GovernateModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory GovernateModel.fromJson(String source) => GovernateModel.fromMap(json.decode(source));

  @override
  String toString() => 'GovernateModel(id: $id, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is GovernateModel &&
      other.id == id &&
      other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
