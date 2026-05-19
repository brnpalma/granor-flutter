import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../shared/models/enums.dart';

part 'account.freezed.dart';
part 'account.g.dart';

@freezed
class Account with _$Account {
  factory Account({
    required String id,
    required String name,
    required AccountType type,
    required double initialBalance,
    @Default(false) bool ignoreInTotals,
    String? color,
  }) = _Account;

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);
}
