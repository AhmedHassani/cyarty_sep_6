import 'dart:convert';

class NewsItem {
  int? id;
  String? title;
  String? content;
  String? created_at;
  int? from_user_id;
  int? to_user_id;
  String? type;
  int? post_id;
  int? room_id;
  Sender? sender;
  NewsItem({
    this.id,
    this.title,
    this.content,
    this.created_at,
    this.from_user_id,
    this.to_user_id,
    this.type,
    this.post_id,
    this.room_id,
    this.sender,
  });

  NewsItem copyWith({
    int? id,
    String? title,
    String? content,
    String? created_at,
    int? from_user_id,
    int? to_user_id,
    String? type,
    int? post_id,
    int? room_id,
    Sender? sender,
  }) {
    return NewsItem(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      created_at: created_at ?? this.created_at,
      from_user_id: from_user_id ?? this.from_user_id,
      to_user_id: to_user_id ?? this.to_user_id,
      type: type ?? this.type,
      post_id: post_id ?? this.post_id,
      room_id: room_id ?? this.room_id,
      sender: sender ?? this.sender,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'created_at': created_at,
      'from_user_id': from_user_id,
      'to_user_id': to_user_id,
      'type': type,
      'post_id': post_id,
      'room_id': room_id,
      'sender': sender?.toMap(),
    };
  }

  factory NewsItem.fromMap(Map<String, dynamic> map) {
    return NewsItem(
      id: map['id']?.toInt(),
      title: map['title'],
      content: map['content'],
      created_at: map['created_at'],
      from_user_id: map['from_user_id']?.toInt(),
      to_user_id: map['to_user_id']?.toInt(),
      type: map['type'],
      post_id: map['post_id']?.toInt(),
      room_id: map['room_id']?.toInt(),
      sender: map['sender'] != null ? Sender.fromMap(map['sender']) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory NewsItem.fromJson(String source) =>
      NewsItem.fromMap(json.decode(source));

  @override
  String toString() {
    return 'NewsItem(id: $id, title: $title, content: $content, created_at: $created_at, from_user_id: $from_user_id, to_user_id: $to_user_id, type: $type, post_id: $post_id, room_id: $room_id, sender: $sender)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NewsItem &&
        other.id == id &&
        other.title == title &&
        other.content == content &&
        other.created_at == created_at &&
        other.from_user_id == from_user_id &&
        other.to_user_id == to_user_id &&
        other.type == type &&
        other.post_id == post_id &&
        other.room_id == room_id &&
        other.sender == sender;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        content.hashCode ^
        created_at.hashCode ^
        from_user_id.hashCode ^
        to_user_id.hashCode ^
        type.hashCode ^
        post_id.hashCode ^
        room_id.hashCode ^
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
      'id': id,
      'name': name,
    };
  }

  factory Sender.fromMap(Map<String, dynamic> map) {
    return Sender(
      id: map['id']?.toInt(),
      name: map['name'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Sender.fromJson(String source) => Sender.fromMap(json.decode(source));

  @override
  String toString() => 'Sender(id: $id, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Sender && other.id == id && other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
