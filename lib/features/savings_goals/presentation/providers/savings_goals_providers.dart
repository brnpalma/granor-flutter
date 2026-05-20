import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../data/savings_goal_repository.dart';
import '../../domain/savings_goal.dart';

part 'savings_goals_providers.g.dart';

@riverpod
Stream<List<SavingsGoal>> savingsGoals(Ref ref) {
  final repo = ref.watch(savingsGoalRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.watchAll();
}

@riverpod
class SavingsGoalsNotifier extends _$SavingsGoalsNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(SavingsGoal goal) async {
    final repo = ref.read(savingsGoalRepositoryProvider);
    if (repo == null) return;
    await repo.create(goal.copyWith(id: const Uuid().v4()));
  }

  Future<void> save(SavingsGoal goal) async {
    final repo = ref.read(savingsGoalRepositoryProvider);
    if (repo == null) return;
    await repo.update(goal);
  }

  Future<void> delete(String id) async {
    final repo = ref.read(savingsGoalRepositoryProvider);
    if (repo == null) return;
    await repo.delete(id);
  }
}
