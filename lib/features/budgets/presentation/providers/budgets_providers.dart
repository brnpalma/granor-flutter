import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../data/budget_repository.dart';
import '../../domain/budget.dart';

part 'budgets_providers.g.dart';

@riverpod
Stream<List<Budget>> budgets(Ref ref) {
  final repo = ref.watch(budgetRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.watchAll();
}

@riverpod
class BudgetsNotifier extends _$BudgetsNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(Budget budget) async {
    final repo = ref.read(budgetRepositoryProvider);
    if (repo == null) return;
    await repo.create(budget.copyWith(id: const Uuid().v4()));
  }

  Future<void> save(Budget budget) async {
    final repo = ref.read(budgetRepositoryProvider);
    if (repo == null) return;
    await repo.update(budget);
  }

  Future<void> delete(String id) async {
    final repo = ref.read(budgetRepositoryProvider);
    if (repo == null) return;
    await repo.delete(id);
  }
}
