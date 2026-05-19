import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_card.freezed.dart';
part 'credit_card.g.dart';

@freezed
class AppCreditCard with _$AppCreditCard {
  factory AppCreditCard({
    required String id,
    required String name,
    required double limit,
    required int closingDay,
    required int dueDay,
    required String defaultAccountId,
    String? color,
  }) = _AppCreditCard;

  factory AppCreditCard.fromJson(Map<String, dynamic> json) =>
      _$AppCreditCardFromJson(json);
}
