import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/transaction.dart';

part 'transaction_repository.g.dart';

@riverpod
TransactionRepository? transactionRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return TransactionRepository(userId: user.uid);
}

class TransactionRepository {
  final String userId;
  TransactionRepository({required this.userId});

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('users/$userId/transactions');

  static const _txTypeLabels = {
    // labels PT
    'Receita': 'receita',
    'Despesa': 'despesa',
    'Transferência': 'transferencia',
    'Estorno Cartão': 'estornoCartao',
    // English values
    'income': 'receita',
    'expense': 'despesa',
    'transfer': 'transferencia',
    'cardRefund': 'estornoCartao',
  };

  static const _recurrenceLabels = {
    'Diária': 'diaria',
    'Semanal': 'semanal',
    'Mensal': 'mensal',
    'Anual': 'anual',
  };

  Map<String, dynamic> _normalizeTx(Map<String, dynamic> data, String id) {
    final raw = {...data, 'id': id};
    // Required String fields — guard against null stored in Firestore
    raw['description'] = (raw['description'] as String?) ?? '';
    raw['accountId'] = (raw['accountId'] as String?) ?? '';
    raw['type'] = (raw['type'] as String?) ?? 'despesa';
    // Normalize type label -> enum name
    final type = raw['type'] as String;
    if (_txTypeLabels.containsKey(type)) {
      raw['type'] = _txTypeLabels[type];
    }
    // Normalize Firestore Timestamp -> ISO string
    final date = raw['date'];
    if (date is Timestamp) {
      raw['date'] = date.toDate().toIso8601String();
    } else if (date == null) {
      raw['date'] = DateTime.now().toIso8601String();
    }
    // amount null guard
    raw['amount'] = (raw['amount'] as num?)?.toDouble() ?? 0.0;
    // Normalize recurrence period label if present
    if (raw['recurrence'] is Map) {
      final rec = Map<String, dynamic>.from(raw['recurrence'] as Map);
      final period = rec['period'] as String?;
      if (period != null && _recurrenceLabels.containsKey(period)) {
        rec['period'] = _recurrenceLabels[period];
      }
      // Normalize recurrence endDate Timestamp
      final endDate = rec['endDate'];
      if (endDate is Timestamp) {
        rec['endDate'] = endDate.toDate().toIso8601String();
      }
      raw['recurrence'] = rec;
    }
    return raw;
  }

  Stream<List<AppTransaction>> watchByMonth(DateTime month) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 0, 23, 59, 59);
    return _col
        .where('date',
            isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('date', isLessThanOrEqualTo: Timestamp.fromDate(end))
        .snapshots()
        .map((s) => s.docs
            .map((d) => AppTransaction.fromJson(_normalizeTx(d.data(), d.id)))
            .toList());
  }

  Stream<List<AppTransaction>> watchFixed() => _col
      .where('isFixed', isEqualTo: true)
      .snapshots()
      .map((s) => s.docs
          .map((d) => AppTransaction.fromJson(_normalizeTx(d.data(), d.id)))
          .toList());

  Future<void> create(AppTransaction tx) =>
      _col.doc(tx.id).set(tx.toJson()..remove('id'));

  Future<void> update(AppTransaction tx) =>
      _col.doc(tx.id).update(tx.toJson()..remove('id'));

  Future<void> delete(String id) => _col.doc(id).delete();
}
