class ItemModel {
  bool? success;
  List<Data>? data;
  String? message;

  ItemModel({this.success, this.data, this.message});

  ItemModel.fromJson(Map<String, dynamic> json) {
    success = json["success"];
    if (json["data"] != null) {
      data = <Data>[];
      json["data"].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json["message"];
  }
}

class Data {
  int? id;
  int? brandId;
  int? modelId;
  String? year;
  String? forData;
  String? color;
  String? unit;
  String? price;
  int? userId;
  int? serviceId;
  int? serviceTypeId;
  String? description;
  String? status;
  BrandModel? brand;
  BrandModel? model;
  BrandModel? user;
  List<Images>? images;

  Data({
    this.id,
    this.brandId,
    this.modelId,
    this.year,
    this.forData,
    this.color,
    this.unit,
    this.price,
    this.userId,
    this.serviceId,
    this.serviceTypeId,
    this.description,
    this.status,
    this.brand,
    this.model,
    this.user,
    this.images,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    brandId = json["brand_id"];
    modelId = json["model_id"];
    year = json["year"];
    forData = json["for"];
    color = json["color"];
    unit = json["unit"];
    price = json["price"];
    userId = json["user_id"];
    serviceId = json["service_id"];
    serviceTypeId = json["service_type_id"];
    description = json["description"];
    status = json["status"];
    brand = json["brand"] != null ? BrandModel.fromJson(json["brand"]) : null;
    model = json["model"] != null ? BrandModel.fromJson(json["model"]) : null;
    user = json["user"] != null ? BrandModel.fromJson(json["user"]) : null;
    if (json["images"] != null) {
      images = <Images>[];
      json["images"].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
  }
}

class BrandModel {
  int? id;
  String? name;

  BrandModel({this.id, this.name});

  BrandModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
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
  int? vehicleId;

  Images({this.id, this.imagePath, this.vehicleId});

  Images.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    imagePath = json["image_path"];
    vehicleId = json["vehicle_id"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["image_path"] = imagePath;
    data["vehicle_id"] = vehicleId;
    return data;
  }
}
