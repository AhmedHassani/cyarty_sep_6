import "package:cyarty/config/user_type.dart";
import "package:cyarty/model/request/json_serializable.dart";
import "package:cyarty/model/response/post_model.dart";
import "package:cyarty/model/response/service_model.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "logged_user.freezed.dart";
part "logged_user.g.dart";

@freezed
class LoggedUser with _$LoggedUser {
  @jsonSerializable
  const factory LoggedUser({
    required ID id,
    required String name,
    required String? email,
    required String phone,
    required UserType userType,
    required String? imagePath,
    required ServiceModel? service,
  }) = _LoggedUser;

  factory LoggedUser.fromJson(Map<String, dynamic> json) =>
      _$LoggedUserFromJson(json);
}
