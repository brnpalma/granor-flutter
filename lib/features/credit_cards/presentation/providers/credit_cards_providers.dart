import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../data/credit_card_repository.dart';
import '../../domain/credit_card.dart';

part 'credit_cards_providers.g.dart';

@riverpod
Stream<List<AppCreditCard>> creditCards(Ref ref) {
  final repo = ref.watch(creditCardRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.watchAll();
}

@riverpod
class CreditCardsNotifier extends _$CreditCardsNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(AppCreditCard card) async {
    final repo = ref.read(creditCardRepositoryProvider);
    if (repo == null) return;
    await repo.create(card.copyWith(id: const Uuid().v4()));
  }

  Future<void> save(AppCreditCard card) async {
    final repo = ref.read(creditCardRepositoryProvider);
    if (repo == null) return;
    await repo.update(card);
  }

  Future<void> delete(String id) async {
    final repo = ref.read(creditCardRepositoryProvider);
    if (repo == null) return;
    await repo.delete(id);
  }
}
