import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

@freezed
class UserPreferences with _$UserPreferences {
  factory UserPreferences({
    @Default('system') String themeMode,
    @Default('pt_BR') String locale,
    @Default(true) bool showBalance,
    @Default(false) bool showCents,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
