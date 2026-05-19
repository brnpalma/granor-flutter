// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecurrenceImpl _$$RecurrenceImplFromJson(Map<String, dynamic> json) =>
    _$RecurrenceImpl(
      period: $enumDecode(_$RecurrencePeriodEnumMap, json['period']),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      groupId: json['groupId'] as String?,
    );

Map<String, dynamic> _$$RecurrenceImplToJson(_$RecurrenceImpl instance) =>
    <String, dynamic>{
      'period': _$RecurrencePeriodEnumMap[instance.period]!,
      'endDate': instance.endDate?.toIso8601String(),
      'groupId': instance.groupId,
    };

const _$RecurrencePeriodEnumMap = {
  RecurrencePeriod.diaria: 'diaria',
  RecurrencePeriod.semanal: 'semanal',
  RecurrencePeriod.mensal: 'mensal',
  RecurrencePeriod.anual: 'anual',
};

_$AppTransactionImpl _$$AppTransactionImplFromJson(Map<String, dynamic> json) =>
    _$AppTransactionImpl(
      id: json['id'] as String,
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      amount: (json['amount'] as num).toDouble(),
      description: json['description'] as String,
      date: DateTime.parse(json['date'] as String),
      accountId: json['accountId'] as String,
      categoryId: json['categoryId'] as String?,
      toAccountId: json['toAccountId'] as String?,
      creditCardId: json['creditCardId'] as String?,
      recurrence: json['recurrence'] == null
          ? null
          : Recurrence.fromJson(json['recurrence'] as Map<String, dynamic>),
      isFixed: json['isFixed'] as bool? ?? false,
      isPaid: json['isPaid'] as bool? ?? false,
    );

Map<String, dynamic> _$$AppTransactionImplToJson(
        _$AppTransactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'amount': instance.amount,
      'description': instance.description,
      'date': instance.date.toIso8601String(),
      'accountId': instance.accountId,
      'categoryId': instance.categoryId,
      'toAccountId': instance.toAccountId,
      'creditCardId': instance.creditCardId,
      'recurrence': instance.recurrence,
      'isFixed': instance.isFixed,
      'isPaid': instance.isPaid,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.receita: 'receita',
  TransactionType.despesa: 'despesa',
  TransactionType.transferencia: 'transferencia',
  TransactionType.estornoCartao: 'estornoCartao',
};
