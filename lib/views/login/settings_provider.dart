import "package:flutter/material.dart";
import "package:freezed_annotation/freezed_annotation.dart";
import "package:riverpod_annotation/riverpod_annotation.dart";
import "package:useful_hook/useful_hook.dart";

part "settings_provider.freezed.dart";
part "settings_provider.g.dart";

class LocalStringJsonConverter extends JsonConverter<Locale, String> {
  const LocalStringJsonConverter();
  @override
  Locale fromJson(String json) => Locale(json);
  @override
  String toJson(Locale object) => object.toString().split("_").first;
}

class ThemeModeStringJsonConverter extends JsonConverter<ThemeMode, String> {
  const ThemeModeStringJsonConverter();
  @override
  ThemeMode fromJson(String json) => switch (json) {
        "light" => ThemeMode.light,
        "dark" => ThemeMode.dark,
        _ => ThemeMode.system
      };
  @override
  String toJson(ThemeMode object) => object.name;
}

class ColorStringJsonConverter extends JsonConverter<Color, String> {
  const ColorStringJsonConverter();
  @override
  Color fromJson(String json) => Color(int.parse(json));
  @override
  String toJson(Color object) => object.value.toString();
}

const Locale defaultLocale = Locale("ar");
const ThemeMode defaultThemeMode = ThemeMode.system;
const Color defaultSeedColor = Color(0xff009B9F);

@freezed
class AppSettings with _$AppSettings {
  const AppSettings._();

  @JsonSerializable(
    explicitToJson: true,
    converters: [
      LocalStringJsonConverter(),
      ThemeModeStringJsonConverter(),
      ColorStringJsonConverter(),
    ],
  )
  factory AppSettings({
    @Default(defaultLocale) Locale? locale,
    @Default(defaultThemeMode) ThemeMode themeMode,
    @Default(defaultSeedColor) Color seedColor,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}

@riverpod
class SettingsPreference extends _$SettingsPreference
    with ObjectPreferenceProviderMixin {
  @override
  @protected
  String get key => "settings";

  @override
  AppSettings fromJson(Map<String, dynamic> map) => AppSettings.fromJson(map);

  @override
  Map<String, dynamic> toJson(AppSettings value) => value.toJson();

  @override
  AppSettings build() => firstBuild(AppSettings());

  Future<AppSettings> toggleThemeMode(Brightness defaultBrightness) async {
    final themeMode = switch (state.themeMode) {
      ThemeMode.system =>
        defaultBrightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.light,
    };
    return updateValue(state.copyWith(themeMode: themeMode));
  }

  Future<AppSettings> setLocale(Locale? locale) {
    return updateValue(state.copyWith(locale: locale));
  }

  Future<AppSettings> setThemeMode(ThemeMode themeMode) {
    return updateValue(state.copyWith(themeMode: themeMode));
  }
}
