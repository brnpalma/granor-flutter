import 'package:flutter/material.dart';
import '../../domain/transaction.dart';
import '../../../../shared/models/enums.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/theme/app_colors.dart';

class TransactionCard extends StatelessWidget {
  final AppTransaction transaction;
  final VoidCallback? onTap;

  const TransactionCard({super.key, required this.transaction, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isIncome = transaction.type == TransactionType.receita ||
        transaction.type == TransactionType.estornoCartao;
    final isTransfer = transaction.type == TransactionType.transferencia;

    final Color amountColor;
    if (isIncome) {
      amountColor = isDark ? AppColors.incomeDark : AppColors.incomeLight;
    } else if (isTransfer) {
      amountColor = isDark ? AppColors.transferDark : AppColors.transferLight;
    } else {
      amountColor = isDark ? AppColors.expenseDark : AppColors.expenseLight;
    }

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: amountColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            isIncome
                ? Icons.arrow_downward
                : isTransfer
                    ? Icons.swap_horiz
                    : Icons.arrow_upward,
            color: amountColor,
            size: 20,
          ),
        ),
        title: Text(transaction.description),
        subtitle: Text(formatShortDate(transaction.date),
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              isIncome
                  ? '+${formatBRL(transaction.amount)}'
                  : isTransfer
                      ? formatBRL(transaction.amount)
                      : '-${formatBRL(transaction.amount)}',
              style: TextStyle(
                  color: amountColor, fontWeight: FontWeight.w600),
            ),
            if (!transaction.isPaid)
              Text('Pendente',
                  style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}
