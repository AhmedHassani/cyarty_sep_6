class Post {
  int? id;
  String? content;
  int? userId;
  String? status;
  String? price;
  String? per;
  int? serviceTypeId;
  int? serviceId;
  String? modelToLoad;
  String? createdAt;
  String? postedAgo;
  User? user;
  Service? service;
  Service? serviceType;
  List<Images>? images;

  Post(
      {this.id,
      this.content,
      this.userId,
      this.status,
      this.price,
      this.per,
      this.serviceTypeId,
      this.serviceId,
      this.modelToLoad,
      this.createdAt,
      this.postedAgo,
      this.user,
      this.service,
      this.serviceType,
      this.images,});

  Post.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    content = json["content"];
    userId = json["user_id"];
    status = json["status"];
    price = json["price"];
    per = json["per"];
    serviceTypeId = json["service_type_id"];
    serviceId = json["service_id"];
    modelToLoad = json["model_to_load"];
    createdAt = json["created_at"];
    postedAgo = json["posted_ago"];
    user = json["user"] != null ? User.fromJson(json["user"]) : null;
    service =
        json["service"] != null ? Service.fromJson(json["service"]) : null;
    serviceType = json["service_type"] != null
        ? Service.fromJson(json["service_type"])
        : null;
    if (json["images"] != null) {
      images = <Images>[];
      json["images"].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["content"] = content;
    data["user_id"] = userId;
    data["status"] = status;
    data["price"] = price;
    data["per"] = per;
    data["service_type_id"] = serviceTypeId;
    data["service_id"] = serviceId;
    data["model_to_load"] = modelToLoad;
    data["created_at"] = createdAt;
    data["posted_ago"] = postedAgo;
    if (user != null) {
      data["user"] = user!.toJson();
    }
    if (service != null) {
      data["service"] = service!.toJson();
    }
    if (serviceType != null) {
      data["service_type"] = serviceType!.toJson();
    }
    if (images != null) {
      data["images"] = images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? userType;
  String? phone;

  User({this.id, this.name, this.userType, this.phone});

  User.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    userType = json["user_type"];
    phone = json["phone"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["name"] = name;
    data["user_type"] = userType;
    return data;
  }
}

class Service {
  int? id;
  String? name;
  String? address;

  Service({this.id, this.name, this.address});

  Service.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    address = json["address"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["name"] = name;
    return data;
  }
}

class Images {
  int? id;
  String? imagePath;
  int? postId;

  Images({this.id, this.imagePath, this.postId});

  Images.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    imagePath = json["image_path"];
    postId = json["post_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["image_path"] = imagePath;
    data["post_id"] = postId;
    return data;
  }
}
