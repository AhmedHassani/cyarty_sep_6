import "dart:io";

import "package:dio/dio.dart";
import "package:freezed_annotation/freezed_annotation.dart";

const JsonSerializable jsonSerializable = JsonSerializable(
    fieldRename: FieldRename.snake,
    createToJson: true,
    createFactory: true,
    checked: true,
    explicitToJson: true,
    converters: [
      FileMultipartFileConvertor(),
    ]);

class FileMultipartFileConvertor extends JsonConverter<File, MultipartFile> {
  const FileMultipartFileConvertor();

  @override
  File fromJson(MultipartFile json) => throw UnimplementedError();

  @override
  MultipartFile toJson(File object) {
    return MultipartFile.fromFileSync(
      object.path,
      filename: object.path.split("/").last,
    );
  }
}
