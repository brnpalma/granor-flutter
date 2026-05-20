import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/budgets_providers.dart';
import '../widgets/budget_form_sheet.dart';
import '../../../../shared/widgets/empty_state.dart';

void _openBudgetSheet(BuildContext context, {budget}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => BudgetFormSheet(existing: budget),
  );
}

class BudgetsPage extends ConsumerWidget {
  const BudgetsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetsAsync = ref.watch(budgetsProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
          child: Row(
            children: [
              Text('Orçamentos',
                  style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _openBudgetSheet(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Novo orçamento'),
              ),
            ],
          ),
        ),
        Expanded(
          child: budgetsAsync.when(
            loading: () =>
                const Center(child: CircularProgressIndicator()),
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
                    title: Text(budgets[i].categoryId.isNotEmpty
                        ? budgets[i].categoryId
                        : 'Sem categoria'),
                    subtitle: Text(
                        'R\$ ${budgets[i].amount.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: 'Editar',
                      onPressed: () =>
                          _openBudgetSheet(context, budget: budgets[i]),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
