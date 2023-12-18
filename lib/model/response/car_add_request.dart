import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:cyarty/model/id.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:dio/dio.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "car_add_request.freezed.dart";
part "car_add_request.g.dart";

@freezed
class CarForSalePostAddRequest with _$CarForSalePostAddRequest {
  @jsonSerializable
  const factory CarForSalePostAddRequest({
    required String type,
    required String content,
    required CarPerUnit per,
    required CarServiceType serviceTypeId,
    required CarDistanceUnit unit,
    required int price,
    required ID brandId,
    required ID modelId,
    required String phoneNumber,
    required String? address,
    required int year,
    required String color,
    required int distanceValue,
    @JsonKey(name: "images[]")
    @FileMultipartFileConvertor()
    required List<File> images,
  }) = _CarForSalePostAddRequest;

  factory CarForSalePostAddRequest.fromJson(Map<String, dynamic> json) =>
      _$CarForSalePostAddRequestFromJson(json);
}

@freezed
class CarForRentalPostAddRequest with _$CarForRentalPostAddRequest {
  @jsonSerializable
  const factory CarForRentalPostAddRequest({
    required String type,
    required String content,
    required CarPerUnit per,
    required int year,
    required String color,
    required CarServiceType serviceTypeId,
    required int price,
    required ID brandId,
    required ID modelId,
    required String phoneNumber,
    required String? address,
    @JsonKey(name: "images[]")
    @FileMultipartFileConvertor()
    required List<File> images,
  }) = _CarForRentalPostAddRequest;

  factory CarForRentalPostAddRequest.fromJson(Map<String, dynamic> json) =>
      _$CarForRentalPostAddRequestFromJson(json);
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

class FileMultipartFileConvertor extends JsonConverter<File, MultipartFile> {
  const FileMultipartFileConvertor();

  @override
  File fromJson(MultipartFile json) {
    return File(json.filename!);
  }

  @override
  MultipartFile toJson(File object) {
    return MultipartFile.fromFileSync(
      object.path,
      filename: object.path.split("/").last,
    );
  }
}

@JsonEnum()
enum CarServiceType {
  @JsonValue(1)
  forSale,
  @JsonValue(2)
  forRent,
  @JsonValue(3)
  forExchange,
  @JsonValue(4)
  spareParts,
}

@freezed
class CarSparePartsAddRequest with _$CarSparePartsAddRequest {
  @jsonSerializable
  const factory CarSparePartsAddRequest({
    required String type,
    required String content,
    required CarPerUnit per,
    required CarServiceType serviceTypeId,
    required int price,
    required ID brandId,
    required ID modelId,
    required String phoneNumber,
    required String? address,
    required int fromYear,
    required int toYear,
    required SparePartsType status,
    @JsonKey(name: "images[]")
    @FileMultipartFileConvertor()
    required List<File> images,
  }) = _CarSparePartsAddRequest;

  factory CarSparePartsAddRequest.fromJson(Map<String, dynamic> json) =>
      _$CarSparePartsAddRequestFromJson(json);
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
