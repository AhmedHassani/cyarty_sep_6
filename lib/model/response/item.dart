class ItemModel {
	bool? success;
	List<Data>? data;
	String? message;

	ItemModel({this.success, this.data, this.message});

	ItemModel.fromJson(Map<String, dynamic> json) {
		success = json['success'];
		if (json['data'] != null) {
			data = <Data>[];
			json['data'].forEach((v) { data!.add(new Data.fromJson(v)); });
		}
		message = json['message'];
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
	Brand? brand;
	Brand? model;
	Brand? user;
	List<Images>? images;

	Data({this.id, this.brandId, this.modelId, this.year, this.forData, this.color, this.unit, this.price, this.userId, this.serviceId, this.serviceTypeId, this.description, this.status, this.brand, this.model, this.user, this.images});

	Data.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		brandId = json['brand_id'];
		modelId = json['model_id'];
		year = json['year'];
		forData = json['for'];
		color = json['color'];
		unit = json['unit'];
		price = json['price'];
		userId = json['user_id'];
		serviceId = json['service_id'];
		serviceTypeId = json['service_type_id'];
		description = json['description'];
		status = json['status'];
		brand = json['brand'] != null ? new Brand.fromJson(json['brand']) : null;
		model = json['model'] != null ? new Brand.fromJson(json['model']) : null;
		user = json['user'] != null ? new Brand.fromJson(json['user']) : null;
		if (json['images'] != null) {
			images = <Images>[];
			json['images'].forEach((v) { images!.add(new Images.fromJson(v)); });
		}
	}


}

class Brand {
	int? id;
	String? name;

	Brand({this.id, this.name});

	Brand.fromJson(Map<String, dynamic> json) {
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
	int? vehicleId;

	Images({this.id, this.imagePath, this.vehicleId});

	Images.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		imagePath = json['image_path'];
		vehicleId = json['vehicle_id'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['id'] = this.id;
		data['image_path'] = this.imagePath;
		data['vehicle_id'] = this.vehicleId;
		return data;
	}
}

