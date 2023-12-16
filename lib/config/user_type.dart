import "package:freezed_annotation/freezed_annotation.dart";

part "user_type.g.dart";

@JsonEnum(alwaysCreate: true)
enum UserType {
  customer,
  vendor;

  String toJson() => _$UserTypeEnumMap[this]!;
}
