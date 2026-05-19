import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../../../shared/providers/selected_month_provider.dart';
import '../../data/transaction_repository.dart';
import '../../domain/transaction.dart';
import '../../domain/fixed_transaction_projector.dart';

part 'transactions_providers.g.dart';

@riverpod
Stream<List<AppTransaction>> transactions(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  final repo = ref.watch(transactionRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.watchByMonth(month);
}

@riverpod
Stream<List<AppTransaction>> fixedTransactions(Ref ref) {
  final repo = ref.watch(transactionRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.watchFixed();
}

@riverpod
List<AppTransaction> projectedTransactions(Ref ref) {
  final month = ref.watch(selectedMonthProvider);
  final fixed = ref.watch(fixedTransactionsProvider).valueOrNull ?? [];
  return FixedTransactionProjector.project(templates: fixed, month: month);
}

@riverpod
class TransactionsNotifier extends _$TransactionsNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(AppTransaction tx) async {
    final repo = ref.read(transactionRepositoryProvider);
    if (repo == null) return;
    await repo.create(tx.copyWith(id: const Uuid().v4()));
  }

  Future<void> save(AppTransaction tx) async {
    final repo = ref.read(transactionRepositoryProvider);
    if (repo == null) return;
    await repo.update(tx);
  }

  Future<void> delete(String id) async {
    final repo = ref.read(transactionRepositoryProvider);
    if (repo == null) return;
    await repo.delete(id);
  }
}
