import "dart:convert";

class Image {
  int? serviceID;
  String? imagePath;

  Image({
    this.serviceID,
    this.imagePath,
  });

  Image copyWith({
    int? serviceID,
    String? imagePath,
  }) {
    return Image(
      serviceID: serviceID ?? this.serviceID,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "service_id": serviceID,
      "image_path": imagePath,
    };
  }

  factory Image.fromMap(Map<String, dynamic> map) {
    return Image(
      serviceID: map["service_id"]?.toInt(),
      imagePath: map["image_path"],
    );
  }

  String toJson() => json.encode(toMap());

  factory Image.fromJson(String source) => Image.fromMap(json.decode(source));

  @override
  String toString() => "Image(service_id: $serviceID, image_path: $imagePath)";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Image &&
        other.serviceID == serviceID &&
        other.imagePath == imagePath;
  }

  @override
  int get hashCode => serviceID.hashCode ^ imagePath.hashCode;
}
