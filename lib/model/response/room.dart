import 'dart:convert';

// "room_id": 2,
// "user_id": 8,
// "user_name": "hiba jasim",
// "user_image": null
class Room {
  final int roomID;
  final int userID;
  final String userName;
  Room({
    required this.roomID,
    required this.userID,
    required this.userName,
  });

  Room copyWith({
    int? roomID,
    int? userID,
    String? userName,
  }) {
    return Room(
      roomID: roomID ?? this.roomID,
      userID: userID ?? this.userID,
      userName: userName ?? this.userName,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'room_id': roomID,
      'user_id': userID,
      'user_name': userName,
    };
  }

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      roomID: map['room_id']?.toInt() ?? 0,
      userID: map['user_id']?.toInt() ?? 0,
      userName: map['user_name'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Room.fromJson(String source) => Room.fromMap(json.decode(source));

  @override
  String toString() =>
      'Room(room_id: $roomID, user_id: $userID, user_name: $userName)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Room &&
        other.roomID == roomID &&
        other.userID == userID &&
        other.userName == userName;
  }

  @override
  int get hashCode => roomID.hashCode ^ userID.hashCode ^ userName.hashCode;
}
