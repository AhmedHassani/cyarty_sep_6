import "dart:convert";

import "package:flutter/foundation.dart";

import "package:cyarty/model/response/image.dart";

class Images {
  List<Image> images;
  Images({
    required this.images,
  });

  Images copyWith({
    List<Image>? images,
  }) {
    return Images(
      images: images ?? this.images,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "images": images.map((x) => x.toMap()).toList(),
    };
  }

  factory Images.fromMap(Map<String, dynamic> map) {
    return Images(
      images: List<Image>.from(map["images"]?.map((x) => Image.fromMap(x))),
    );
  }

  String toJson() => json.encode(toMap());

  factory Images.fromJson(String source) => Images.fromMap(json.decode(source));

  @override
  String toString() => "Images(images: $images)";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is Images &&
      listEquals(other.images, images);
  }

  @override
  int get hashCode => images.hashCode;
}
