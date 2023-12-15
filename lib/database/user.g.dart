// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserResultAdapter extends TypeAdapter<UserResult> {
  @override
  final int typeId = 1;

  @override
  UserResult read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserResult(
      id: fields[0] as int,
      name: fields[1] as String,
      type: fields[2] as String,
      phone: fields[4] as String,
      token: fields[3] as String,
      serviceType: fields[5] as String,
      serviceID: fields[6] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, UserResult obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.token)
      ..writeByte(4)
      ..write(obj.phone)
      ..writeByte(5)
      ..write(obj.serviceType)
      ..writeByte(6)
      ..write(obj.serviceID);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserResultAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
