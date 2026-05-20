import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../accounts/presentation/providers/accounts_providers.dart';
import '../../../transactions/presentation/providers/transactions_providers.dart';
import '../../../credit_cards/presentation/providers/credit_cards_providers.dart';
import '../../../budgets/presentation/providers/budgets_providers.dart';
import '../../../categories/presentation/providers/categories_providers.dart';
import '../../../accounts/domain/balance_calculator.dart';
import '../../../credit_cards/domain/invoice_calculator.dart';
import '../../../accounts/domain/account.dart';
import '../../../credit_cards/domain/credit_card.dart';
import '../../../budgets/domain/budget.dart';
import '../../../transactions/domain/transaction.dart';
import '../../../../shared/providers/selected_month_provider.dart';
import '../../../../shared/models/enums.dart';

part 'dashboard_providers.g.dart';

@riverpod
double totalBalance(Ref ref) {
  final accounts = ref.watch(accountsProvider).valueOrNull ?? [];
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  final month = ref.watch(selectedMonthProvider);
  return accounts.fold(0.0, (sum, acc) {
    if (acc.ignoreInTotals) return sum;
    return sum +
        BalanceCalculator.currentBalance(
          accountId: acc.id,
          initialBalance: acc.initialBalance,
          transactions: transactions,
          month: month,
        );
  });
}

@riverpod
double monthIncome(Ref ref) {
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  return transactions
      .where((t) => t.type.name == 'receita' && t.isPaid)
      .fold(0.0, (s, t) => s + t.amount);
}

@riverpod
double monthExpense(Ref ref) {
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  return transactions
      .where((t) => t.type.name == 'despesa' && t.isPaid)
      .fold(0.0, (s, t) => s + t.amount);
}

// ──────────────────────────────────────────────
// Pure Riverpod providers (no code-gen, no .g.dart needed)
// ──────────────────────────────────────────────

double _txDelta(AppTransaction tx, String accountId) {
  switch (tx.type) {
    case TransactionType.receita:
      return tx.accountId == accountId ? tx.amount : 0;
    case TransactionType.despesa:
      return tx.accountId == accountId ? -tx.amount : 0;
    case TransactionType.transferencia:
      if (tx.accountId == accountId) return -tx.amount;
      if (tx.toAccountId == accountId) return tx.amount;
      return 0;
    case TransactionType.estornoCartao:
      return tx.accountId == accountId ? tx.amount : 0;
  }
}

/// Daily balance data for the balance chart.
/// Returns list of (day, balance) for each day in the selected month.
final dailyBalanceProvider = Provider<List<({int day, double balance})>>((ref) {
  final accounts = ref.watch(accountsProvider).valueOrNull ?? [];
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  final month = ref.watch(selectedMonthProvider);

  final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
  final activeAccounts = accounts.where((a) => !a.ignoreInTotals).toList();

  final List<({int day, double balance})> result = [];
  for (int day = 1; day <= daysInMonth; day++) {
    final endOfDay = DateTime(month.year, month.month, day, 23, 59, 59);
    double dayBalance = 0;
    for (final acc in activeAccounts) {
      double bal = acc.initialBalance;
      for (final tx in transactions) {
        if (tx.date.isAfter(endOfDay)) continue;
        if (!tx.isPaid) continue;
        bal += _txDelta(tx, acc.id);
      }
      dayBalance += bal;
    }
    result.add((day: day, balance: dayBalance));
  }
  return result;
});

/// Initial balance (sum of all accounts' initialBalance, excluding ignored)
final initialBalanceProvider = Provider<double>((ref) {
  final accounts = ref.watch(accountsProvider).valueOrNull ?? [];
  return accounts
      .where((a) => !a.ignoreInTotals)
      .fold(0.0, (s, a) => s + a.initialBalance);
});

/// Forecast balance = sum of forecast for all active accounts
final forecastBalanceProvider = Provider<double>((ref) {
  final accounts = ref.watch(accountsProvider).valueOrNull ?? [];
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  final month = ref.watch(selectedMonthProvider);
  return accounts.fold(0.0, (sum, acc) {
    if (acc.ignoreInTotals) return sum;
    return sum +
        BalanceCalculator.forecastBalance(
          accountId: acc.id,
          initialBalance: acc.initialBalance,
          transactions: transactions,
          month: month,
        );
  });
});

/// Accounts with their current and forecast balances.
typedef AccountBalanceData = ({
  Account account,
  double currentBalance,
  double forecastBalance,
});

final accountsWithBalanceProvider = Provider<List<AccountBalanceData>>((ref) {
  final accounts = ref.watch(accountsProvider).valueOrNull ?? [];
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  final month = ref.watch(selectedMonthProvider);

  return accounts.map((acc) {
    final current = BalanceCalculator.currentBalance(
      accountId: acc.id,
      initialBalance: acc.initialBalance,
      transactions: transactions,
      month: month,
    );
    final forecast = BalanceCalculator.forecastBalance(
      accountId: acc.id,
      initialBalance: acc.initialBalance,
      transactions: transactions,
      month: month,
    );
    return (account: acc, currentBalance: current, forecastBalance: forecast);
  }).toList();
});

/// Credit cards with their invoice totals and due dates.
typedef CreditCardInvoiceData = ({
  AppCreditCard card,
  double invoiceTotal,
  DateTime dueDate,
});

final creditCardsWithInvoiceProvider =
    Provider<List<CreditCardInvoiceData>>((ref) {
  final cards = ref.watch(creditCardsProvider).valueOrNull ?? [];
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  final month = ref.watch(selectedMonthProvider);

  return cards.map((card) {
    final total = InvoiceCalculator.invoiceTotal(
      creditCardId: card.id,
      closingDay: card.closingDay,
      referenceMonth: month,
      transactions: transactions,
    );
    final due = DateTime(month.year, month.month, card.dueDay);
    return (card: card, invoiceTotal: total, dueDate: due);
  }).toList();
});

/// Budget spending data.
typedef BudgetSpendingData = ({
  Budget budget,
  String categoryName,
  Color categoryColor,
  String categoryIcon,
  double spent,
  double pct,
});

final budgetsWithSpendingProvider = Provider<List<BudgetSpendingData>>((ref) {
  final budgets = ref.watch(budgetsProvider).valueOrNull ?? [];
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  final cats = ref.watch(categoriesProvider).valueOrNull ?? [];

  // Index by ID and by lowercase name for flexible lookup
  final catById = {for (final c in cats) c.id: c};
  final catByName = {for (final c in cats) c.name.toLowerCase(): c};

  return budgets.map((budget) {
    final catId = budget.categoryId;
    // Try exact ID match, then name match
    final cat = catById[catId] ?? catByName[catId.toLowerCase()];

    // Fallback name: category name → raw categoryId → 'Sem categoria'
    String displayName;
    if (cat != null && cat.name.isNotEmpty) {
      displayName = cat.name;
    } else if (catId.isNotEmpty) {
      displayName = catId;
    } else {
      displayName = 'Sem categoria';
    }

    final spent = transactions
        .where((t) =>
            (t.categoryId == catId ||
             (cat != null && t.categoryId == cat.id)) &&
            t.type == TransactionType.despesa &&
            t.isPaid)
        .fold(0.0, (s, t) => s + t.amount);
    final pct = budget.amount > 0 ? (spent / budget.amount).clamp(0.0, 1.0).toDouble() : 0.0;
    final color = cat != null && cat.color.isNotEmpty ? _parseColor(cat.color) : Colors.grey;
    return (
      budget: budget,
      categoryName: displayName,
      categoryColor: color,
      categoryIcon: cat?.icon ?? 'category',
      spent: spent,
      pct: pct,
    );
  }).toList();
});

/// Spending grouped by category for the reports chart.
typedef CategorySpendingData = ({
  String categoryId,
  String name,
  Color color,
  String icon,
  double total,
});

final spendingByCategoryProvider =
    Provider<List<CategorySpendingData>>((ref) {
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  final cats = ref.watch(categoriesProvider).valueOrNull ?? [];

  final catMap = {for (final c in cats) c.id: c};

  final Map<String, double> totals = {};
  for (final tx in transactions) {
    if (tx.type != TransactionType.despesa) continue;
    if (!tx.isPaid) continue;
    if (tx.categoryId == null) continue;
    totals[tx.categoryId!] = (totals[tx.categoryId!] ?? 0) + tx.amount;
  }

  return totals.entries.map((e) {
    final cat = catMap[e.key];
    return (
      categoryId: e.key,
      name: cat?.name ?? 'Sem categoria',
      color: cat != null ? _parseColor(cat.color) : Colors.grey,
      icon: cat?.icon ?? 'category',
      total: e.value,
    );
  }).toList()
    ..sort((a, b) => b.total.compareTo(a.total));
});

Color _parseColor(String hex) {
  try {
    return Color(int.parse('0xFF$hex'));
  } catch (_) {
    return Colors.grey;
  }
}
