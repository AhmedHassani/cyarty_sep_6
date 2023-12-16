import "package:freezed_annotation/freezed_annotation.dart";

part "pagination_model.freezed.dart";
part "pagination_model.g.dart";

@Freezed(genericArgumentFactories: true)
class PaginationModel<T extends Object> with _$PaginationModel<T> {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: true,
    createFactory: true,
    checked: true,
    explicitToJson: true,
    genericArgumentFactories: true,
  )
  const factory PaginationModel({
    required List<T> data,
  }) = _PaginationModel<T>;

  factory PaginationModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) =>
      _$PaginationModelFromJson<T>(json, fromJsonT);
}
