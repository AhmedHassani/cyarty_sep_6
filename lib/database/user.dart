import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 1)
class UserResult {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String type;
  @HiveField(3)
  final String token;
  @HiveField(4)
  final String phone;

  UserResult(
      {required this.id,
      required this.name,
      required this.type,
      required this.phone,
      required this.token});
}
