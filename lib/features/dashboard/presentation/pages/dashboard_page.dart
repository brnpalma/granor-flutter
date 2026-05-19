import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/dashboard_providers.dart';
import '../widgets/kpi_card.dart';
import '../widgets/balance_chart.dart';
import '../widgets/accounts_summary.dart';
import '../widgets/credit_cards_summary.dart';
import '../widgets/budgets_summary.dart';
import '../widgets/reports_chart.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/theme/app_colors.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balance = ref.watch(totalBalanceProvider);
    final income = ref.watch(monthIncomeProvider);
    final expense = ref.watch(monthExpenseProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KpiCard(
            label: 'Saldo Total',
            value: formatBRL(balance),
            icon: Icons.account_balance_wallet_outlined,
            valueColor: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: KpiCard(
                  label: 'Receitas',
                  value: formatBRL(income),
                  icon: Icons.arrow_downward,
                  valueColor:
                      isDark ? AppColors.incomeDark : AppColors.incomeLight,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: KpiCard(
                  label: 'Despesas',
                  value: formatBRL(expense),
                  icon: Icons.arrow_upward,
                  valueColor:
                      isDark ? AppColors.expenseDark : AppColors.expenseLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const BalanceChart(),
          const SizedBox(height: 8),
          const AccountsSummary(),
          const SizedBox(height: 8),
          const CreditCardsSummary(),
          const SizedBox(height: 8),
          const BudgetsSummary(),
          const SizedBox(height: 8),
          const ReportsChart(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
