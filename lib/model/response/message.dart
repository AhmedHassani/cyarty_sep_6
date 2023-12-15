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
  final int userFromID;
  final int userToID;
  final int roomID;
  final String contentType;
  final String? message;
  final String? mediaPath;
  final String? createdAt;
  final String? updatedAt;
  final Map<String, dynamic>? from;
  final Map<String, dynamic>? to;

  Message(
    this.id,
    this.userFromID,
    this.userToID,
    this.roomID,
    this.contentType,
    this.message,
    this.mediaPath,
    this.createdAt,
    this.updatedAt,
    this.from,
    this.to,
  );

  Message copyWith({
    int? id,
    int? userFromID,
    int? userToID,
    int? roomID,
    String? contentType,
    String? message,
    String? mediaPath,
    String? createdAt,
    String? updatedAt,
    Map<String, dynamic>? from,
    Map<String, dynamic>? to,
  }) {
    return Message(
      id ?? this.id,
      userFromID ?? this.userFromID,
      userToID ?? this.userToID,
      roomID ?? this.roomID,
      contentType ?? this.contentType,
      message ?? this.message,
      mediaPath ?? this.mediaPath,
      createdAt ?? this.createdAt,
      updatedAt ?? this.updatedAt,
      from ?? this.from,
      to ?? this.to,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_from_id': userFromID,
      'user_to_id': userToID,
      'room_id': roomID,
      'content_type': contentType,
      'message': message,
      'media_path': mediaPath,
      'created_at': createdAt,
      'updated_at': updatedAt,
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
    return 'Message(id: $id, user_from_id: $userFromID, user_to_id: $userToID, room_id: $roomID, content_type: $contentType, message: $message, media_path: $mediaPath, created_at: $createdAt, updated_at: $updatedAt, from: $from, to: $to)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Message &&
        other.id == id &&
        other.userFromID == userFromID &&
        other.userToID == userToID &&
        other.roomID == roomID &&
        other.contentType == contentType &&
        other.message == message &&
        other.mediaPath == mediaPath &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        mapEquals(other.from, from) &&
        mapEquals(other.to, to);
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userFromID.hashCode ^
        userToID.hashCode ^
        roomID.hashCode ^
        contentType.hashCode ^
        message.hashCode ^
        mediaPath.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode ^
        from.hashCode ^
        to.hashCode;
  }
}
