import 'package:flutter_test/flutter_test.dart';
import 'package:granor/features/accounts/domain/balance_calculator.dart';
import 'package:granor/features/transactions/domain/transaction.dart';
import 'package:granor/shared/models/enums.dart';

void main() {
  final accountId = 'acc-1';
  final month = DateTime(2025, 1);

  AppTransaction tx({
    required String id,
    required TransactionType type,
    required double amount,
    required DateTime date,
    bool isPaid = true,
    String? toAccountId,
  }) =>
      AppTransaction(
        id: id,
        type: type,
        amount: amount,
        description: 'test',
        date: date,
        accountId: accountId,
        isPaid: isPaid,
        toAccountId: toAccountId,
      );

  group('BalanceCalculator.currentBalance', () {
    test('returns initial balance when no transactions', () {
      final result = BalanceCalculator.currentBalance(
        accountId: accountId,
        initialBalance: 1000,
        transactions: [],
        month: month,
      );
      expect(result, 1000);
    });

    test('adds income to balance', () {
      final result = BalanceCalculator.currentBalance(
        accountId: accountId,
        initialBalance: 1000,
        transactions: [
          tx(id: '1', type: TransactionType.receita, amount: 500, date: DateTime(2025, 1, 10)),
        ],
        month: month,
      );
      expect(result, 1500);
    });

    test('subtracts expense from balance', () {
      final result = BalanceCalculator.currentBalance(
        accountId: accountId,
        initialBalance: 1000,
        transactions: [
          tx(id: '1', type: TransactionType.despesa, amount: 200, date: DateTime(2025, 1, 10)),
        ],
        month: month,
      );
      expect(result, 800);
    });

    test('ignores unpaid transactions', () {
      final result = BalanceCalculator.currentBalance(
        accountId: accountId,
        initialBalance: 1000,
        transactions: [
          tx(id: '1', type: TransactionType.despesa, amount: 200, date: DateTime(2025, 1, 10), isPaid: false),
        ],
        month: month,
      );
      expect(result, 1000);
    });

    test('ignores future transactions', () {
      final result = BalanceCalculator.currentBalance(
        accountId: accountId,
        initialBalance: 1000,
        transactions: [
          tx(id: '1', type: TransactionType.receita, amount: 500, date: DateTime(2025, 2, 1)),
        ],
        month: month,
      );
      expect(result, 1000);
    });
  });

  group('BalanceCalculator.forecastBalance', () {
    test('includes unpaid transactions within month', () {
      final result = BalanceCalculator.forecastBalance(
        accountId: accountId,
        initialBalance: 1000,
        transactions: [
          tx(id: '1', type: TransactionType.despesa, amount: 200, date: DateTime(2025, 1, 10), isPaid: false),
        ],
        month: month,
      );
      expect(result, 800);
    });

    test('excludes unpaid transactions before month', () {
      final result = BalanceCalculator.forecastBalance(
        accountId: accountId,
        initialBalance: 1000,
        transactions: [
          tx(id: '1', type: TransactionType.despesa, amount: 200, date: DateTime(2024, 12, 15), isPaid: false),
        ],
        month: month,
      );
      expect(result, 1000);
    });
  });
}
