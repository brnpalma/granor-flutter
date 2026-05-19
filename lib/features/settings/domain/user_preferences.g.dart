// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserPreferencesImpl _$$UserPreferencesImplFromJson(
        Map<String, dynamic> json) =>
    _$UserPreferencesImpl(
      themeMode: json['themeMode'] as String? ?? 'system',
      locale: json['locale'] as String? ?? 'pt_BR',
      showBalance: json['showBalance'] as bool? ?? true,
      showCents: json['showCents'] as bool? ?? false,
    );

Map<String, dynamic> _$$UserPreferencesImplToJson(
        _$UserPreferencesImpl instance) =>
    <String, dynamic>{
      'themeMode': instance.themeMode,
      'locale': instance.locale,
      'showBalance': instance.showBalance,
      'showCents': instance.showCents,
    };
