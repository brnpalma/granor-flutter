import 'transaction.dart';
import '../../../shared/models/enums.dart';

class FixedTransactionProjector {
  /// Projects fixed monthly transactions into the given [month].
  /// For each transaction with [isFixed] = true and monthly recurrence,
  /// returns a projected (unpaid) copy dated on the same day within [month].
  static List<AppTransaction> project({
    required List<AppTransaction> templates,
    required DateTime month,
  }) {
    final result = <AppTransaction>[];
    for (final tx in templates) {
      if (!tx.isFixed) continue;
      final rec = tx.recurrence;
      if (rec == null || rec.period != RecurrencePeriod.mensal) continue;
      if (rec.endDate != null &&
          rec.endDate!.isBefore(DateTime(month.year, month.month))) {
        continue;
      }
      final projectedDate = DateTime(
          month.year, month.month, tx.date.day);
      result.add(tx.copyWith(
        id: '${tx.id}_proj_${month.year}_${month.month}',
        date: projectedDate,
        isPaid: false,
      ));
    }
    return result;
  }
}
