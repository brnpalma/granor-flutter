import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/preferences_repository.dart';
import '../../domain/user_preferences.dart';

part 'settings_providers.g.dart';

@riverpod
Stream<UserPreferences> userPreferences(Ref ref) =>
    ref.watch(preferencesRepositoryProvider).watch();

@riverpod
class SettingsNotifier extends _$SettingsNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> save(UserPreferences prefs) =>
      ref.read(preferencesRepositoryProvider).save(prefs);
}
