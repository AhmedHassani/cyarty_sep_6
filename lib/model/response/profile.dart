class UserProfile {
  int? id;
  String? token;
  String? name;
  String? type;
  String? phone;
  String? email;

  List? images;
  ProfileServiceType? serviceType;
  ProfileService? service;

  UserProfile({
    this.id,
    this.token,
    this.name,
    this.type,
    this.phone,
    this.email,
    this.images,
    this.serviceType,
    this.service,
  });

  UserProfile.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    token = json["token"];
    name = json["name"];
    type = json["user_type"];
    phone = json["phone"];
    email = json["email"];

    if (json["images"] != null) {
      images = [];
      json["images"].forEach((v) {
        images!.add(v);
      });
    }
    serviceType = json["service_type"] != null
        ? ProfileServiceType.fromJson(json["service_type"])
        : null;
    service = json["service"] != null
        ? ProfileService.fromJson(json["service"])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["token"] = token;
    data["name"] = name;
    data["type"] = type;
    data["phone"] = phone;
    data["email"] = email;

    if (images != null) {
      data["images"] = images!.map((v) => v.toJson()).toList();
    }
    if (serviceType != null) {
      data["service_type"] = serviceType!.toJson();
    }
    if (service != null) {
      data["service"] = service!.toJson();
    }
    return data;
  }
}

class ProfileServiceType {
  int? id;
  String? name;
  String? description;
  String? imagePath;
  Pivot? pivot;

  ProfileServiceType({
    this.id,
    this.name,
    this.description,
    this.imagePath,
    this.pivot,
  });

  ProfileServiceType.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    description = json["description"];
    imagePath = json["image_path"];

    pivot = json["pivot"] != null ? Pivot.fromJson(json["pivot"]) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["name"] = name;
    data["description"] = description;
    data["image_path"] = imagePath;

    if (pivot != null) {
      data["pivot"] = pivot!.toJson();
    }
    return data;
  }
}

class Pivot {
  int? userId;
  int? serviceId;

  Pivot({this.userId, this.serviceId});

  Pivot.fromJson(Map<String, dynamic> json) {
    userId = json["user_id"];
    serviceId = json["service_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["user_id"] = userId;
    data["service_id"] = serviceId;
    return data;
  }
}

class ProfileService {
  int? id;
  String? name;
  String? address;
  String? phone;
  int? governorateId;
  int? cityId;
  int? userId;
  int? serviceTypeId;
  String? description;
  String? createdAt;
  String? updatedAt;
  List<ServiceImages>? images;

  ProfileService(
      {this.id,
      this.name,
      this.address,
      this.phone,
      this.governorateId,
      this.cityId,
      this.userId,
      this.serviceTypeId,
      this.description,
      this.createdAt,
      this.updatedAt,
      this.images,});

  ProfileService.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    address = json["address"];
    phone = json["phone"];
    governorateId = json["governorate_id"];
    cityId = json["city_id"];
    userId = json["user_id"];
    serviceTypeId = json["service_type_id"];
    description = json["description"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    if (json["images"] != null) {
      images = <ServiceImages>[];
      json["images"].forEach((v) {
        images!.add(ServiceImages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["name"] = name;
    data["address"] = address;
    data["phone"] = phone;
    data["governorate_id"] = governorateId;
    data["city_id"] = cityId;
    data["user_id"] = userId;
    data["service_type_id"] = serviceTypeId;
    data["description"] = description;
    data["created_at"] = createdAt;
    data["updated_at"] = updatedAt;
    if (images != null) {
      data["images"] = images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ServiceImages {
  int? id;
  String? imagePath;
  int? serviceId;

  ServiceImages({this.id, this.imagePath, this.serviceId});

  ServiceImages.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    imagePath = json["image_path"];
    serviceId = json["service_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["image_path"] = imagePath;
    data["service_id"] = serviceId;
    return data;
  }
}
