class Profile {
  int? id;
  String? token;
  String? name;
  String? type;
  String? phone;
  String? email;

  List? images;
  ServiceType? serviceType;
  Service? service;

  Profile(
      {this.id,
      this.token,
      this.name,
      this.type,
      this.phone,
      this.email,
      this.images,
      this.serviceType,
      this.service});

  Profile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    token = json['token'];
    name = json['name'];
    type = json['user_type'];
    phone = json['phone'];
    email = json['email'];

    if (json['images'] != null) {
      images = [];
      json['images'].forEach((v) {
        images!.add(v);
      });
    }
    serviceType = json['service_type'] != null
        ? new ServiceType.fromJson(json['service_type'])
        : null;
    service =
        json['service'] != null ? new Service.fromJson(json['service']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['token'] = this.token;
    data['name'] = this.name;
    data['type'] = this.type;
    data['phone'] = this.phone;
    data['email'] = this.email;

    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    if (this.serviceType != null) {
      data['service_type'] = this.serviceType!.toJson();
    }
    if (this.service != null) {
      data['service'] = this.service!.toJson();
    }
    return data;
  }
}

class ServiceType {
  int? id;
  String? name;
  String? description;
  String? imagePath;
  Null? createdAt;
  Null? updatedAt;
  Pivot? pivot;

  ServiceType(
      {this.id,
      this.name,
      this.description,
      this.imagePath,
      this.createdAt,
      this.updatedAt,
      this.pivot});

  ServiceType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    pivot = json['pivot'] != null ? new Pivot.fromJson(json['pivot']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.pivot != null) {
      data['pivot'] = this.pivot!.toJson();
    }
    return data;
  }
}

class Pivot {
  int? userId;
  int? serviceId;

  Pivot({this.userId, this.serviceId});

  Pivot.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    serviceId = json['service_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['service_id'] = this.serviceId;
    return data;
  }
}

class Service {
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
  List<Images>? images;

  Service(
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
      this.images});

  Service.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    phone = json['phone'];
    governorateId = json['governorate_id'];
    cityId = json['city_id'];
    userId = json['user_id'];
    serviceTypeId = json['service_type_id'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(new Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['address'] = this.address;
    data['phone'] = this.phone;
    data['governorate_id'] = this.governorateId;
    data['city_id'] = this.cityId;
    data['user_id'] = this.userId;
    data['service_type_id'] = this.serviceTypeId;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  int? id;
  String? imagePath;
  int? serviceId;

  Images({this.id, this.imagePath, this.serviceId});

  Images.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imagePath = json['image_path'];
    serviceId = json['service_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['image_path'] = this.imagePath;
    data['service_id'] = this.serviceId;
    return data;
  }
}
