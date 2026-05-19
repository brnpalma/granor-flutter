import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../shared/models/enums.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

@freezed
class Recurrence with _$Recurrence {
  factory Recurrence({
    required RecurrencePeriod period,
    DateTime? endDate,
    String? groupId,
  }) = _Recurrence;

  factory Recurrence.fromJson(Map<String, dynamic> json) =>
      _$RecurrenceFromJson(json);
}

@freezed
class AppTransaction with _$AppTransaction {
  factory AppTransaction({
    required String id,
    required TransactionType type,
    required double amount,
    required String description,
    required DateTime date,
    required String accountId,
    String? categoryId,
    String? toAccountId,
    String? creditCardId,
    Recurrence? recurrence,
    @Default(false) bool isFixed,
    @Default(false) bool isPaid,
  }) = _AppTransaction;

  factory AppTransaction.fromJson(Map<String, dynamic> json) =>
      _$AppTransactionFromJson(json);
}
