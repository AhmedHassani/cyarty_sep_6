// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_provider.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppSettingsImpl _$$AppSettingsImplFromJson(Map<String, dynamic> json) =>
    _$AppSettingsImpl(
      locale: _$JsonConverterFromJson<String, Locale>(
              json['locale'], const LocalStringJsonConverter().fromJson) ??
          defaultLocale,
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
      'locale': _$JsonConverterToJson<String, Locale>(
          instance.locale, const LocalStringJsonConverter().toJson),
      'themeMode':
          const ThemeModeStringJsonConverter().toJson(instance.themeMode),
      'seedColor': const ColorStringJsonConverter().toJson(instance.seedColor),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$settingsPreferenceHash() =>
    r'badb898f7e601c68c88e1077148e494a79cf039e';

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
