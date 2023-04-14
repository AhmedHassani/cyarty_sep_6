class Brand {
  int? id;
  String? name;
  List<Models>? models;

  Brand({this.id, this.name, this.models});

  Brand.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    if (json['models'] != null) {
      models = <Models>[];
      json['models'].forEach((v) {
        models!.add(Models.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (models != null) {
      data['models'] = models!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Models {
  int? id;
  String? name;
  int? brandId;

  Models({this.id, this.name, this.brandId});

  Models.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    brandId = json['brand_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['brand_id'] = brandId;
    return data;
  }
}