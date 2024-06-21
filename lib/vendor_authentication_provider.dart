import 'package:cyarty/common_lib.dart';
import 'package:cyarty/preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'vendor_authentication_provider.g.dart';

@riverpod
class VendorAuthentication extends _$VendorAuthentication
    with NullablePreferenceNotifierMixin<LoginResponse> {
  @protected
  @override
  String get key => Preferences.vendorAuthentication;

  @override
  LoginResponse? build() => firstBuild();

  @override
  LoginResponse? fromJson(Map<String, dynamic>? map) {
    return map == null ? null : LoginResponse.fromJson(map);
  }

  @override
  Map<String, dynamic>? toJson(LoginResponse? value) {
    return value?.toJson();
  }
}
