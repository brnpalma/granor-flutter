import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/savings_goals_providers.dart';
import '../widgets/savings_goal_form_sheet.dart';
import '../../../../shared/widgets/empty_state.dart';

void _openGoalSheet(BuildContext context, {goal}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => SavingsGoalFormSheet(existing: goal),
  );
}

class SavingsGoalsPage extends ConsumerWidget {
  const SavingsGoalsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalsAsync = ref.watch(savingsGoalsProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
          child: Row(
            children: [
              Text('Metas de Economia',
                  style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _openGoalSheet(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Nova meta'),
              ),
            ],
          ),
        ),
        Expanded(
          child: goalsAsync.when(
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Erro: $e')),
            data: (goals) {
              if (goals.isEmpty) {
                return const EmptyState(
                  icon: Icons.savings_outlined,
                  title: 'Sem metas',
                  subtitle: 'Crie metas de economia.',
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: goals.length,
                itemBuilder: (_, i) {
                  final goal = goals[i];
                  final pct = goal.targetAmount > 0
                      ? (goal.currentAmount / goal.targetAmount)
                          .clamp(0.0, 1.0)
                      : 0.0;
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 8, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  goal.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                          fontWeight: FontWeight.w600),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit_outlined),
                                tooltip: 'Editar',
                                onPressed: () =>
                                    _openGoalSheet(context, goal: goal),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(value: pct),
                          const SizedBox(height: 4),
                          Text(
                              'R\$ ${goal.currentAmount.toStringAsFixed(2)} / R\$ ${goal.targetAmount.toStringAsFixed(2)}'),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
