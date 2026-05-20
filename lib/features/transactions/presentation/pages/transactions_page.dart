import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/transactions_providers.dart';
import '../widgets/transaction_form_sheet.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/skeleton_card.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/models/enums.dart';

void _openTransactionSheet(BuildContext context, {tx}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => TransactionFormSheet(existing: tx),
  );
}

class TransactionsPage extends ConsumerWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final txAsync = ref.watch(transactionsProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
          child: Row(
            children: [
              Text('Transações',
                  style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _openTransactionSheet(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Nova'),
              ),
            ],
          ),
        ),
        Expanded(
          child: txAsync.when(
            loading: () => ListView.builder(
              itemCount: 8,
              itemBuilder: (_, __) => const SkeletonCard(),
            ),
            error: (e, _) => Center(child: Text('Erro: $e')),
            data: (txList) {
              if (txList.isEmpty) {
                return const EmptyState(
                  icon: Icons.swap_horiz_outlined,
                  title: 'Sem transações',
                  subtitle: 'Use o botão + para registrar.',
                );
              }
              final sorted = [...txList]
                ..sort((a, b) => b.date.compareTo(a.date));
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: sorted.length,
                itemBuilder: (context, index) {
                  final tx = sorted[index];
                  final isDark =
                      Theme.of(context).brightness == Brightness.dark;
                  Color amountColor;
                  switch (tx.type) {
                    case TransactionType.receita:
                    case TransactionType.estornoCartao:
                      amountColor = isDark
                          ? AppColors.incomeDark
                          : AppColors.incomeLight;
                    case TransactionType.despesa:
                      amountColor = isDark
                          ? AppColors.expenseDark
                          : AppColors.expenseLight;
                    case TransactionType.transferencia:
                      amountColor = isDark
                          ? AppColors.transferDark
                          : AppColors.transferLight;
                  }
                  final isIncome = tx.type == TransactionType.receita ||
                      tx.type == TransactionType.estornoCartao;
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        isIncome
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        color: amountColor,
                      ),
                      title: Text(tx.description),
                      subtitle: Text(formatShortDate(tx.date)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            isIncome
                                ? '+${formatBRL(tx.amount)}'
                                : '-${formatBRL(tx.amount)}',
                            style: TextStyle(
                                color: amountColor,
                                fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            icon: const Icon(Icons.edit_outlined, size: 20),
                            tooltip: 'Editar',
                            onPressed: () =>
                                _openTransactionSheet(context, tx: tx),
                          ),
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
