// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppCreditCardImpl _$$AppCreditCardImplFromJson(Map<String, dynamic> json) =>
    _$AppCreditCardImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      limit: (json['limit'] as num).toDouble(),
      closingDay: (json['closingDay'] as num).toInt(),
      dueDay: (json['dueDay'] as num).toInt(),
      defaultAccountId: json['defaultAccountId'] as String,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$AppCreditCardImplToJson(_$AppCreditCardImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'limit': instance.limit,
      'closingDay': instance.closingDay,
      'dueDay': instance.dueDay,
      'defaultAccountId': instance.defaultAccountId,
      'color': instance.color,
    };
