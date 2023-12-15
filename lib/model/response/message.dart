import 'dart:convert';

import 'package:flutter/foundation.dart';

// {
//   "id": 1,
//   "user_from_id": 8,
//   "user_to_id": 2,
//   "room_id": 1,
//   "content_type": "text",
//   "message": "hi",
//   "media_path": null,
//   "created_at": "2022-12-21 02:24:48",
//   "updated_at": "2022-12-21 02:24:48",
//   "from": {
//     "id": 8,
//     "name": "hiba jasim"
//   },
//   "to": {
//     "id": 2,
//     "name": "vendor1"
//   }
class Message {
  final int id;
  final int user_from_id;
  final int user_to_id;
  final int room_id;
  final String content_type;
  final String? message;
  final String? media_path;
  final String? created_at;
  final String? updated_at;
  final Map<String, dynamic>? from;
  final Map<String, dynamic>? to;

  Message(
    this.id,
    this.user_from_id,
    this.user_to_id,
    this.room_id,
    this.content_type,
    this.message,
    this.media_path,
    this.created_at,
    this.updated_at,
    this.from,
    this.to,
  );

  Message copyWith({
    int? id,
    int? user_from_id,
    int? user_to_id,
    int? room_id,
    String? content_type,
    String? message,
    String? media_path,
    String? created_at,
    String? updated_at,
    Map<String, dynamic>? from,
    Map<String, dynamic>? to,
  }) {
    return Message(
      id ?? this.id,
      user_from_id ?? this.user_from_id,
      user_to_id ?? this.user_to_id,
      room_id ?? this.room_id,
      content_type ?? this.content_type,
      message ?? this.message,
      media_path ?? this.media_path,
      created_at ?? this.created_at,
      updated_at ?? this.updated_at,
      from ?? this.from,
      to ?? this.to,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_from_id': user_from_id,
      'user_to_id': user_to_id,
      'room_id': room_id,
      'content_type': content_type,
      'message': message,
      'media_path': media_path,
      'created_at': created_at,
      'updated_at': updated_at,
      'from': from,
      'to': to,
    };
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      map['id']?.toInt() ?? 0,
      map['user_from_id']?.toInt() ?? 0,
      map['user_to_id']?.toInt() ?? 0,
      map['room_id']?.toInt() ?? 0,
      map['content_type'] ?? '',
      map['message'],
      map['media_path'],
      map['created_at'],
      map['updated_at'],
      Map<String, dynamic>.from(map['from']),
      Map<String, dynamic>.from(map['to']),
    );
  }

  String toJson() => json.encode(toMap());

  factory Message.fromJson(String source) =>
      Message.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Message(id: $id, user_from_id: $user_from_id, user_to_id: $user_to_id, room_id: $room_id, content_type: $content_type, message: $message, media_path: $media_path, created_at: $created_at, updated_at: $updated_at, from: $from, to: $to)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Message &&
        other.id == id &&
        other.user_from_id == user_from_id &&
        other.user_to_id == user_to_id &&
        other.room_id == room_id &&
        other.content_type == content_type &&
        other.message == message &&
        other.media_path == media_path &&
        other.created_at == created_at &&
        other.updated_at == updated_at &&
        mapEquals(other.from, from) &&
        mapEquals(other.to, to);
  }

  @override
  int get hashCode {
    return id.hashCode ^
        user_from_id.hashCode ^
        user_to_id.hashCode ^
        room_id.hashCode ^
        content_type.hashCode ^
        message.hashCode ^
        media_path.hashCode ^
        created_at.hashCode ^
        updated_at.hashCode ^
        from.hashCode ^
        to.hashCode;
  }
}
