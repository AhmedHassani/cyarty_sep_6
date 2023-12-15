import "dart:convert";

class GovernorateModel {
  int id;
  String name;

  GovernorateModel({
    required this.id,
    required this.name,
  });

  GovernorateModel copyWith({
    int? id,
    String? name,
  }) {
    return GovernorateModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
    };
  }

  factory GovernorateModel.fromMap(Map<String, dynamic> map) {
    return GovernorateModel(
      id: map["id"]?.toInt() ?? 0,
      name: map["name"] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory GovernorateModel.fromJson(String source) =>
      GovernorateModel.fromMap(json.decode(source));

  @override
  String toString() => "GovernateModel(id: $id, name: $name)";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GovernorateModel && other.id == id && other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
