import 'package:flutter_test/flutter_test.dart';
import 'package:granor/features/credit_cards/domain/invoice_calculator.dart';
import 'package:granor/features/transactions/domain/transaction.dart';
import 'package:granor/shared/models/enums.dart';

void main() {
  group('InvoiceCalculator', () {
    test('computes invoice period correctly', () {
      final period = InvoiceCalculator.invoicePeriod(
        closingDay: 10,
        referenceMonth: DateTime(2025, 2),
      );
      expect(period.start, DateTime(2025, 1, 11));
      expect(period.end.month, 2);
      expect(period.end.day, 10);
    });

    test('totals expenses within invoice period', () {
      final txList = [
        AppTransaction(
          id: '1',
          type: TransactionType.despesa,
          amount: 300,
          description: 'test',
          date: DateTime(2025, 1, 20),
          accountId: 'acc',
          creditCardId: 'card-1',
          isPaid: false,
        ),
        AppTransaction(
          id: '2',
          type: TransactionType.despesa,
          amount: 150,
          description: 'test2',
          date: DateTime(2025, 2, 5),
          accountId: 'acc',
          creditCardId: 'card-1',
          isPaid: false,
        ),
        AppTransaction(
          id: '3',
          type: TransactionType.despesa,
          amount: 999,
          description: 'outside',
          date: DateTime(2025, 2, 15),
          accountId: 'acc',
          creditCardId: 'card-1',
          isPaid: false,
        ),
      ];
      final total = InvoiceCalculator.invoiceTotal(
        creditCardId: 'card-1',
        closingDay: 10,
        referenceMonth: DateTime(2025, 2),
        transactions: txList,
      );
      expect(total, 450);
    });
  });
}
