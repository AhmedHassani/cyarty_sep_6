import 'dart:convert';

import 'package:flutter/foundation.dart';

// "room_id": 2,
// "user_id": 8,
// "user_name": "hiba jasim",
// "user_image": null
class Room {
  final int room_id;
  final int user_id;
  final String user_name;
  Room({
    required this.room_id,
    required this.user_id,
    required this.user_name,
  });

  Room copyWith({
    int? room_id,
    int? user_id,
    String? user_name,
  }) {
    return Room(
      room_id: room_id ?? this.room_id,
      user_id: user_id ?? this.user_id,
      user_name: user_name ?? this.user_name,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'room_id': room_id,
      'user_id': user_id,
      'user_name': user_name,
    };
  }

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      room_id: map['room_id']?.toInt() ?? 0,
      user_id: map['user_id']?.toInt() ?? 0,
      user_name: map['user_name'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Room.fromJson(String source) => Room.fromMap(json.decode(source));

  @override
  String toString() =>
      'Room(room_id: $room_id, user_id: $user_id, user_name: $user_name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Room &&
        other.room_id == room_id &&
        other.user_id == user_id &&
        other.user_name == user_name;
  }

  @override
  int get hashCode => room_id.hashCode ^ user_id.hashCode ^ user_name.hashCode;
}
