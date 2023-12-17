// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_provider.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppSettingsImpl _$$AppSettingsImplFromJson(Map<String, dynamic> json) =>
    _$AppSettingsImpl(
      locale: json['locale'] == null
          ? defaultLocale
          : const LocalStringJsonConverter().fromJson(json['locale'] as String),
      themeMode: json['themeMode'] == null
          ? defaultThemeMode
          : const ThemeModeStringJsonConverter()
              .fromJson(json['themeMode'] as String),
      seedColor: json['seedColor'] == null
          ? defaultSeedColor
          : const ColorStringJsonConverter()
              .fromJson(json['seedColor'] as String),
    );

Map<String, dynamic> _$$AppSettingsImplToJson(_$AppSettingsImpl instance) =>
    <String, dynamic>{
      'locale': const LocalStringJsonConverter().toJson(instance.locale),
      'themeMode':
          const ThemeModeStringJsonConverter().toJson(instance.themeMode),
      'seedColor': const ColorStringJsonConverter().toJson(instance.seedColor),
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$settingsPreferenceHash() =>
    r'28a7d770f47e5c0641e0893e17ae95f1572cd8a4';

/// See also [SettingsPreference].
@ProviderFor(SettingsPreference)
final settingsPreferenceProvider =
    AutoDisposeNotifierProvider<SettingsPreference, AppSettings>.internal(
  SettingsPreference.new,
  name: r'settingsPreferenceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$settingsPreferenceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SettingsPreference = AutoDisposeNotifier<AppSettings>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
