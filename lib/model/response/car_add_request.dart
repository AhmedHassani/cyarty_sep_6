import "dart:io";

import "package:cyarty/common_lib.dart";
import "package:cyarty/model/id.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:dio/dio.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "car_add_request.freezed.dart";
part "car_add_request.g.dart";

@freezed
class CarAddRequest with _$CarAddRequest {
  @jsonSerializable
  const factory CarAddRequest({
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
  }) = _CarAddRequest;

  factory CarAddRequest.fromJson(Map<String, dynamic> json) =>
      _$CarAddRequestFromJson(json);
}

@JsonEnum()
enum CarDistanceUnit { km, mi }

@JsonEnum()
enum CarPerUnit { otp, hour, day, week, month, year }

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
