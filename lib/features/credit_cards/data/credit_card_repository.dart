import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/credit_card.dart';

part 'credit_card_repository.g.dart';

@riverpod
CreditCardRepository? creditCardRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return CreditCardRepository(userId: user.uid);
}

class CreditCardRepository {
  final String userId;
  CreditCardRepository({required this.userId});

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('users/$userId/credit_cards');

  Stream<List<AppCreditCard>> watchAll() => _col.snapshots().map(
        (s) => s.docs
            .map((d) => AppCreditCard.fromJson({...d.data(), 'id': d.id}))
            .toList(),
      );

  Future<void> create(AppCreditCard card) =>
      _col.doc(card.id).set(card.toJson()..remove('id'));

  Future<void> update(AppCreditCard card) =>
      _col.doc(card.id).update(card.toJson()..remove('id'));

  Future<void> delete(String id) => _col.doc(id).delete();
}
