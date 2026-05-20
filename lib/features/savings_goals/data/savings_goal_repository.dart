import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/savings_goal.dart';

part 'savings_goal_repository.g.dart';

@riverpod
SavingsGoalRepository? savingsGoalRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return SavingsGoalRepository(userId: user.uid);
}

class SavingsGoalRepository {
  final String userId;
  SavingsGoalRepository({required this.userId});

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('users/$userId/savings_goals');

  Map<String, dynamic> _normalize(Map<String, dynamic> data, String id) {
    final raw = {...data, 'id': id};
    raw['name'] = (raw['name'] as String?) ?? '';
    raw['targetAmount'] = (raw['targetAmount'] as num?)?.toDouble() ?? 0.0;
    raw['currentAmount'] = (raw['currentAmount'] as num?)?.toDouble() ?? 0.0;
    return raw;
  }

  Stream<List<SavingsGoal>> watchAll() => _col.snapshots().map(
        (s) => s.docs
            .map((d) => SavingsGoal.fromJson(_normalize(d.data(), d.id)))
            .toList(),
      );

  Future<void> create(SavingsGoal goal) =>
      _col.doc(goal.id).set(goal.toJson()..remove('id'));

  Future<void> update(SavingsGoal goal) =>
      _col.doc(goal.id).update(goal.toJson()..remove('id'));

  Future<void> delete(String id) => _col.doc(id).delete();
}
