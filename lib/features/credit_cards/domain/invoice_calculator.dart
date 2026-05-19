import '../../../features/transactions/domain/transaction.dart';
import '../../../shared/models/enums.dart';

class InvoiceCalculator {
  /// Returns the date range for the invoice that covers [referenceMonth].
  /// The invoice closes on [closingDay] of the previous month.
  static ({DateTime start, DateTime end}) invoicePeriod({
    required int closingDay,
    required DateTime referenceMonth,
  }) {
    final closeMonth = DateTime(referenceMonth.year, referenceMonth.month - 1);
    final start = DateTime(
        closeMonth.year, closeMonth.month, closingDay + 1);
    final end = DateTime(
        referenceMonth.year, referenceMonth.month, closingDay, 23, 59, 59);
    return (start: start, end: end);
  }

  /// Returns total expenses for a credit card in the invoice period.
  static double invoiceTotal({
    required String creditCardId,
    required int closingDay,
    required DateTime referenceMonth,
    required List<AppTransaction> transactions,
  }) {
    final period = invoicePeriod(
        closingDay: closingDay, referenceMonth: referenceMonth);
    double total = 0;
    for (final tx in transactions) {
      if (tx.creditCardId != creditCardId) continue;
      if (tx.type != TransactionType.despesa) continue;
      if (tx.date.isBefore(period.start) || tx.date.isAfter(period.end)) {
        continue;
      }
      total += tx.amount;
    }
    return total;
  }
}
