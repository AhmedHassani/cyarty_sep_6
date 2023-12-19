import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:cyarty/models/id.dart";
import "package:cyarty/models/request/json_serializable.dart";
import "package:dio/dio.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "car_add_request.freezed.dart";
part "car_add_request.g.dart";

mixin _CarPostMixin {
  String get type;
  String get phoneNumber;
  String? get address;
  String get content;
}

const String postAddUnionKey = "service_type_id";

@Freezed(unionKey: postAddUnionKey)
class CarPostAddRequest with _$CarPostAddRequest, _CarPostMixin {
  @FreezedUnionValue("1")
  @jsonSerializable
  const factory CarPostAddRequest.forSale({
    @Default("supply") String type,
    required String phoneNumber,
    required String? address,
    required String content,
    required CarPerUnit per,
    required CarDistanceUnit unit,
    required int price,
    required ID brandId,
    required ID modelId,
    required int year,
    required String color,
    required int distanceValue,
    @JsonKey(name: "images[]") required List<File> images,
  }) = CarForSalePostAddRequest;

  @FreezedUnionValue("2")
  @jsonSerializable
  const factory CarPostAddRequest.forRental({
    @Default("supply") String type,
    required String phoneNumber,
    required String? address,
    required String content,
    required CarPerUnit per,
    required int year,
    required String color,
    required int price,
    required ID brandId,
    required ID modelId,
    @JsonKey(name: "images[]") required List<File> images,
  }) = CarForRentalPostAddRequest;

  @FreezedUnionValue("3")
  @jsonSerializable
  const factory CarPostAddRequest.roadAssistant({
    @Default("supply") String type,
    required String phoneNumber,
    required String? address,
    required String content,
    required CarPerUnit per,
    required int price,
    @JsonKey(name: "images[]") required List<File> images,
  }) = CarRoadAssistantPostAddRequest;

  @FreezedUnionValue("4")
  @jsonSerializable
  const factory CarPostAddRequest.spareParts({
    @Default("supply") String type,
    required String phoneNumber,
    required String? address,
    required String content,
    required CarPerUnit per,
    required int price,
    required ID brandId,
    required ID modelId,
    required int fromYear,
    required int toYear,
    required SparePartsType status,
    @JsonKey(name: "images[]") required List<File> images,
  }) = CarSparePartsPostAddRequest;

  @FreezedUnionValue("5")
  @jsonSerializable
  const factory CarPostAddRequest.workshops({
    @Default("supply") String type,
    required String phoneNumber,
    required String? address,
    required String content,
    required CarPerUnit per,
    @JsonKey(name: "images[]") required List<File> images,
  }) = CarWorkshopsPostAddRequest;

  factory CarPostAddRequest.fromJson(Map<String, dynamic> json) =>
      _$CarPostAddRequestFromJson(json);
}

@JsonEnum()
enum CarDistanceUnit { km, mi }

@JsonEnum()
enum CarPerUnit {
  otp,
  hour,
  day,
  week,
  month,
  year;

  localize(AppLocalizations l10n) => switch (this) {
        otp => l10n.otp,
        hour => l10n.hour,
        day => l10n.day,
        week => l10n.week,
        month => l10n.month,
        year => l10n.year,
      };
}

enum SparePartsType {
  @JsonValue("new")
  newPart,
  @JsonValue("old")
  oldPart;

  String localize(AppLocalizations l10n) => switch (this) {
        newPart => l10n.new_,
        oldPart => l10n.old,
      };
}
