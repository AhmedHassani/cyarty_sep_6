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
        models!.add(new Models.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    if (this.models != null) {
      data['models'] = this.models!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['brand_id'] = this.brandId;
    return data;
  }
}