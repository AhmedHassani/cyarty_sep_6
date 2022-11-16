


class NewsItem {
  int? id;
  String? title;
  String? content;
  String? publishedAt;
  String? status;
  List<Images>? images;

  NewsItem(
      {this.id,
      this.title,
      this.content,
      this.publishedAt,
      this.status,
      this.images});

  NewsItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    content = json['content'];
    publishedAt = json['published_at'];
    status = json['status'];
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
    data['title'] = this.title;
    data['content'] = this.content;
    data['published_at'] = this.publishedAt;
    data['status'] = this.status;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  String? imagePath;
  int? newsId;

  Images({this.imagePath, this.newsId});

  Images.fromJson(Map<String, dynamic> json) {
    imagePath = json['image_path'];
    newsId = json['news_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['image_path'] = this.imagePath;
    data['news_id'] = this.newsId;
    return data;
  }
}