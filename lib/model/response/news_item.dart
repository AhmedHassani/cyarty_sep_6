import "dart:convert";

class NewsItem {
  int? id;
  String? title;
  String? content;
  String? createdAt;
  int? fromUserId;
  int? toUserId;
  String? type;
  int? postId;
  int? roomID;
  Sender? sender;
  NewsItem({
    this.id,
    this.title,
    this.content,
    this.createdAt,
    this.fromUserId,
    this.toUserId,
    this.type,
    this.postId,
    this.roomID,
    this.sender,
  });

  NewsItem copyWith({
    int? id,
    String? title,
    String? content,
    String? createdAt,
    int? fromUserID,
    int? toUserID,
    String? type,
    int? postID,
    int? roomID,
    Sender? sender,
  }) {
    return NewsItem(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      fromUserId: fromUserID ?? fromUserId,
      toUserId: toUserID ?? toUserId,
      type: type ?? this.type,
      postId: postID ?? postId,
      roomID: roomID ?? this.roomID,
      sender: sender ?? this.sender,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "content": content,
      "created_at": createdAt,
      "from_user_id": fromUserId,
      "to_user_id": toUserId,
      "type": type,
      "post_id": postId,
      "room_id": roomID,
      "sender": sender?.toMap(),
    };
  }

  factory NewsItem.fromMap(Map<String, dynamic> map) {
    return NewsItem(
      id: map["id"]?.toInt(),
      title: map["title"],
      content: map["content"],
      createdAt: map["created_at"],
      fromUserId: map["from_user_id"]?.toInt(),
      toUserId: map["to_user_id"]?.toInt(),
      type: map["type"],
      postId: map["post_id"]?.toInt(),
      roomID: map["room_id"]?.toInt(),
      sender: map["sender"] != null ? Sender.fromMap(map["sender"]) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory NewsItem.fromJson(String source) =>
      NewsItem.fromMap(json.decode(source));

  @override
  String toString() {
    return "NewsItem(id: $id, title: $title, content: $content, created_at: $createdAt, from_user_id: $fromUserId, to_user_id: $toUserId, type: $type, post_id: $postId, room_id: $roomID, sender: $sender)";
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NewsItem &&
        other.id == id &&
        other.title == title &&
        other.content == content &&
        other.createdAt == createdAt &&
        other.fromUserId == fromUserId &&
        other.toUserId == toUserId &&
        other.type == type &&
        other.postId == postId &&
        other.roomID == roomID &&
        other.sender == sender;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        content.hashCode ^
        createdAt.hashCode ^
        fromUserId.hashCode ^
        toUserId.hashCode ^
        type.hashCode ^
        postId.hashCode ^
        roomID.hashCode ^
        sender.hashCode;
  }
}

class Sender {
  int? id;
  String? name;
  Sender({
    this.id,
    this.name,
  });

  Sender copyWith({
    int? id,
    String? name,
  }) {
    return Sender(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
    };
  }

  factory Sender.fromMap(Map<String, dynamic> map) {
    return Sender(
      id: map["id"]?.toInt(),
      name: map["name"],
    );
  }

  String toJson() => json.encode(toMap());

  factory Sender.fromJson(String source) => Sender.fromMap(json.decode(source));

  @override
  String toString() => "Sender(id: $id, name: $name)";

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Sender && other.id == id && other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
