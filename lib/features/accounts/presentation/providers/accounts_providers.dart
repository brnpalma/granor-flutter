import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../data/account_repository.dart';
import '../../domain/account.dart';

part 'accounts_providers.g.dart';

@riverpod
Stream<List<Account>> accounts(Ref ref) {
  final repo = ref.watch(accountRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.watchAll();
}

@riverpod
class AccountsNotifier extends _$AccountsNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(Account account) async {
    final repo = ref.read(accountRepositoryProvider);
    if (repo == null) return;
    await repo.create(account.copyWith(id: const Uuid().v4()));
  }

  Future<void> save(Account account) async {
    final repo = ref.read(accountRepositoryProvider);
    if (repo == null) return;
    await repo.update(account);
  }

  Future<void> delete(String id) async {
    final repo = ref.read(accountRepositoryProvider);
    if (repo == null) return;
    await repo.delete(id);
  }
}
