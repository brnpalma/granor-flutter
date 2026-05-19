import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/user_preferences.dart';

part 'preferences_repository.g.dart';

@Riverpod(keepAlive: true)
PreferencesRepository preferencesRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  return PreferencesRepository(userId: user!.uid);
}

class PreferencesRepository {
  final String userId;
  PreferencesRepository({required this.userId});

  DocumentReference<Map<String, dynamic>> get _doc =>
      FirebaseFirestore.instance.doc('users/$userId/prefs/settings');

  Stream<UserPreferences> watch() => _doc.snapshots().map((s) =>
      s.exists ? UserPreferences.fromJson(s.data()!) : UserPreferences());

  Future<void> save(UserPreferences prefs) =>
      _doc.set(prefs.toJson(), SetOptions(merge: true));
}
