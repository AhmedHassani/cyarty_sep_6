import "package:dio/dio.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:image_picker/image_picker.dart";

const JsonSerializable jsonSerializable = JsonSerializable(
  fieldRename: FieldRename.snake,
  createToJson: true,
  createFactory: true,
  checked: true,
  explicitToJson: true,
  converters: [
    FileMultipartFileConvertor(),
  ],
);

class FileMultipartFileConvertor extends JsonConverter<XFile, MultipartFile> {
  const FileMultipartFileConvertor();

  @override
  XFile fromJson(MultipartFile json) => throw UnimplementedError();

  @override
  MultipartFile toJson(XFile object) {
    return MultipartFile.fromFileSync(
      object.path,
      filename: object.path.split("/").last,
    );
  }
}
