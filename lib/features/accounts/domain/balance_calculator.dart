import '../../../features/transactions/domain/transaction.dart';
import '../../../shared/models/enums.dart';

class BalanceCalculator {
  /// Calculates the current real balance for an account in a given month.
  /// Only includes paid transactions up to end of [month].
  static double currentBalance({
    required String accountId,
    required double initialBalance,
    required List<AppTransaction> transactions,
    required DateTime month,
  }) {
    final endOfMonth =
        DateTime(month.year, month.month + 1, 0, 23, 59, 59);
    double balance = initialBalance;
    for (final tx in transactions) {
      if (tx.date.isAfter(endOfMonth)) continue;
      if (!tx.isPaid) continue;
      balance += _delta(tx, accountId);
    }
    return balance;
  }

  /// Calculates forecast balance: includes unpaid transactions within [month].
  static double forecastBalance({
    required String accountId,
    required double initialBalance,
    required List<AppTransaction> transactions,
    required DateTime month,
  }) {
    final endOfMonth =
        DateTime(month.year, month.month + 1, 0, 23, 59, 59);
    final startOfMonth = DateTime(month.year, month.month, 1);
    double balance = initialBalance;

    for (final tx in transactions) {
      if (tx.date.isAfter(endOfMonth)) continue;
      // Before month: only paid
      if (tx.date.isBefore(startOfMonth) && !tx.isPaid) continue;
      balance += _delta(tx, accountId);
    }
    return balance;
  }

  static double _delta(AppTransaction tx, String accountId) {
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
}
