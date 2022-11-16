import 'dart:convert';

class Image {
  int? service_id;
  String? image_path;

  Image({
    this.service_id,
    this.image_path,
  });

  Image copyWith({
    int? service_id,
    String? image_path,
  }) {
    return Image(
      service_id: service_id ?? this.service_id,
      image_path: image_path ?? this.image_path,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'service_id': service_id,
      'image_path': image_path,
    };
  }

  factory Image.fromMap(Map<String, dynamic> map) {
    return Image(
      service_id: map['service_id']?.toInt(),
      image_path: map['image_path'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Image.fromJson(String source) => Image.fromMap(json.decode(source));

  @override
  String toString() =>
      'Image(service_id: $service_id, image_path: $image_path)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Image &&
        other.service_id == service_id &&
        other.image_path == image_path;
  }

  @override
  int get hashCode => service_id.hashCode ^ image_path.hashCode;
}
