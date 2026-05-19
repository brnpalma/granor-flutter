import 'package:flutter_test/flutter_test.dart';
import 'package:granor/features/transactions/domain/fixed_transaction_projector.dart';
import 'package:granor/features/transactions/domain/transaction.dart';
import 'package:granor/shared/models/enums.dart';

void main() {
  group('FixedTransactionProjector', () {
    final template = AppTransaction(
      id: 'aluguel',
      type: TransactionType.despesa,
      amount: 1800,
      description: 'Aluguel',
      date: DateTime(2025, 1, 5),
      accountId: 'acc-1',
      isFixed: true,
      recurrence: Recurrence(period: RecurrencePeriod.mensal),
    );

    test('projects fixed transaction into given month', () {
      final projected = FixedTransactionProjector.project(
        templates: [template],
        month: DateTime(2025, 3),
      );
      expect(projected.length, 1);
      expect(projected[0].date.month, 3);
      expect(projected[0].date.day, 5);
      expect(projected[0].isPaid, false);
    });

    test('does not project non-fixed transactions', () {
      final nonFixed = template.copyWith(isFixed: false);
      final projected = FixedTransactionProjector.project(
        templates: [nonFixed],
        month: DateTime(2025, 3),
      );
      expect(projected, isEmpty);
    });

    test('does not project after end date', () {
      final ended = template.copyWith(
        recurrence: Recurrence(
          period: RecurrencePeriod.mensal,
          endDate: DateTime(2025, 2, 28),
        ),
      );
      final projected = FixedTransactionProjector.project(
        templates: [ended],
        month: DateTime(2025, 3),
      );
      expect(projected, isEmpty);
    });
  });
}
