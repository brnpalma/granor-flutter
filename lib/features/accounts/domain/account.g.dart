// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AccountImpl _$$AccountImplFromJson(Map<String, dynamic> json) =>
    _$AccountImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$AccountTypeEnumMap, json['type']),
      initialBalance: (json['initialBalance'] as num).toDouble(),
      ignoreInTotals: json['ignoreInTotals'] as bool? ?? false,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$AccountImplToJson(_$AccountImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$AccountTypeEnumMap[instance.type]!,
      'initialBalance': instance.initialBalance,
      'ignoreInTotals': instance.ignoreInTotals,
      'color': instance.color,
    };

const _$AccountTypeEnumMap = {
  AccountType.contaCorrente: 'contaCorrente',
  AccountType.poupanca: 'poupanca',
  AccountType.carteira: 'carteira',
  AccountType.investimentos: 'investimentos',
  AccountType.outro: 'outro',
};
