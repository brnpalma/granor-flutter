import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/budget.dart';

part 'budget_repository.g.dart';

@riverpod
BudgetRepository? budgetRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return BudgetRepository(userId: user.uid);
}

class BudgetRepository {
  final String userId;
  BudgetRepository({required this.userId});

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('users/$userId/budgets');

  Map<String, dynamic> _normalize(Map<String, dynamic> data, String id) {
    final raw = {...data, 'id': id};
    final catId = (raw['categoryId'] as String?)?.trim() ?? '';
    final name = (raw['name'] as String?)?.trim() ?? '';
    // Se categoryId estiver vazio, usar o campo name como identificador
    raw['categoryId'] = catId.isNotEmpty ? catId : name;
    raw['amount'] = (raw['amount'] as num?)?.toDouble() ?? 0.0;
    return raw;
  }

  Stream<List<Budget>> watchAll() => _col.snapshots().map(
        (s) => s.docs
            .map((d) => Budget.fromJson(_normalize(d.data(), d.id)))
            .toList(),
      );

  Future<void> create(Budget budget) =>
      _col.doc(budget.id).set(budget.toJson()..remove('id'));

  Future<void> update(Budget budget) =>
      _col.doc(budget.id).update(budget.toJson()..remove('id'));

  Future<void> delete(String id) => _col.doc(id).delete();
}
