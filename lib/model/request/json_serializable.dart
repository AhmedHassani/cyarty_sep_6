import "package:freezed_annotation/freezed_annotation.dart";

const JsonSerializable jsonSerializable = JsonSerializable(
  fieldRename: FieldRename.snake,
  createToJson: true,
  createFactory: true,
  checked: true,
  explicitToJson: true,
);
