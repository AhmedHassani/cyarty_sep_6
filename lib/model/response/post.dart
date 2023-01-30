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
      this.images
      
      });

  Post.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['content'];
    userId = json['user_id'];
    status = json['status'];
    price = json['price'];
    per = json['per'];
    serviceTypeId = json['service_type_id'];
    serviceId = json['service_id'];
    modelToLoad = json['model_to_load'];
    createdAt = json['created_at'];
    postedAgo = json['posted_ago'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    service =
        json['service'] != null ? new Service.fromJson(json['service']) : null;
    serviceType = json['service_type'] != null
        ? new Service.fromJson(json['service_type'])
        : null;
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
    data['content'] = this.content;
    data['user_id'] = this.userId;
    data['status'] = this.status;
    data['price'] = this.price;
    data['per'] = this.per;
    data['service_type_id'] = this.serviceTypeId;
    data['service_id'] = this.serviceId;
    data['model_to_load'] = this.modelToLoad;
    data['created_at'] = this.createdAt;
    data['posted_ago'] = this.postedAgo;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.service != null) {
      data['service'] = this.service!.toJson();
    }
    if (this.serviceType != null) {
      data['service_type'] = this.serviceType!.toJson();
    }
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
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
    id = json['id'];
    name = json['name'];
    userType = json['user_type'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['user_type'] = this.userType;
    return data;
  }
}

class Service {
  int? id;
  String? name;

  Service({this.id, this.name});

  Service.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}

class Images {
  int? id;
  String? imagePath;
  int? postId;

  Images({this.id, this.imagePath, this.postId});

  Images.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imagePath = json['image_path'];
    postId = json['post_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['image_path'] = this.imagePath;
    data['post_id'] = this.postId;
    return data;
  }
}
