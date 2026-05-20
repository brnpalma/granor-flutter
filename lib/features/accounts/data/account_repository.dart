import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/account.dart';

part 'account_repository.g.dart';

@riverpod
AccountRepository? accountRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return AccountRepository(userId: user.uid);
}

class AccountRepository {
  final String userId;
  AccountRepository({required this.userId});

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('users/$userId/accounts');

  static const _accountTypeLabels = {
    'Conta Corrente': 'contaCorrente',
    'Poupança': 'poupanca',
    'Carteira': 'carteira',
    'Investimentos': 'investimentos',
    'Outro': 'outro',
  };

  Map<String, dynamic> _normalizeAccount(Map<String, dynamic> data, String id) {
    final raw = {...data, 'id': id};
    raw['name'] = (raw['name'] as String?) ?? '';
    raw['type'] = (raw['type'] as String?) ?? 'outro';
    raw['initialBalance'] = (raw['initialBalance'] as num?)?.toDouble() ?? 0.0;
    final type = raw['type'] as String;
    if (_accountTypeLabels.containsKey(type)) {
      raw['type'] = _accountTypeLabels[type];
    }
    return raw;
  }

  Stream<List<Account>> watchAll() => _col.snapshots().map(
        (s) => s.docs
            .map((d) => Account.fromJson(_normalizeAccount(d.data(), d.id)))
            .toList(),
      );

  Future<void> create(Account account) =>
      _col.doc(account.id).set(account.toJson()..remove('id'));

  Future<void> update(Account account) =>
      _col.doc(account.id).update(account.toJson()..remove('id'));

  Future<void> delete(String id) => _col.doc(id).delete();
}
