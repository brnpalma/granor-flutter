import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/budgets_providers.dart';
import '../../../../shared/widgets/empty_state.dart';

class BudgetsPage extends ConsumerWidget {
  const BudgetsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetsAsync = ref.watch(budgetsProvider);
    return budgetsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Erro: $e')),
      data: (budgets) {
        if (budgets.isEmpty) {
          return const EmptyState(
            icon: Icons.pie_chart_outline,
            title: 'Sem orçamentos',
            subtitle: 'Defina limites por categoria.',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: budgets.length,
          itemBuilder: (_, i) => Card(
            child: ListTile(
              leading: const Icon(Icons.pie_chart_outline),
              title: Text(budgets[i].categoryId),
              subtitle: Text('R\$ ${budgets[i].amount.toStringAsFixed(2)}'),
            ),
          ),
        );
      },
    );
  }
}
