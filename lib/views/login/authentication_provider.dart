import "package:cyarty/common_lib.dart";
import 'package:cyarty/api/models/requests/login_request.dart';
import "package:riverpod_annotation/riverpod_annotation.dart";

part "authentication_provider.g.dart";

@riverpod
class Authentication extends _$Authentication
    with NullableObjectPreferenceProviderMixin<LoginResponse> {
  @protected
  @override
  String get key => "authentication";

  @override
  LoginResponse? build() => firstBuild();

  @override
  LoginResponse? fromJson(Map<String, dynamic>? map) =>
      map == null ? null : LoginResponse.fromJson(map);

  @override
  Map<String, dynamic>? toJson(LoginResponse? value) => value?.toJson();
}
