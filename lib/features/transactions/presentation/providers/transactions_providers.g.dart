// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$transactionsHash() => r'8577406956e430ca67f008c5adf1c6388da2c870';

/// See also [transactions].
@ProviderFor(transactions)
final transactionsProvider =
    AutoDisposeStreamProvider<List<AppTransaction>>.internal(
  transactions,
  name: r'transactionsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$transactionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TransactionsRef = AutoDisposeStreamProviderRef<List<AppTransaction>>;
String _$fixedTransactionsHash() => r'18e83b51577685fecea8443845bca5f84a4a5296';

/// See also [fixedTransactions].
@ProviderFor(fixedTransactions)
final fixedTransactionsProvider =
    AutoDisposeStreamProvider<List<AppTransaction>>.internal(
  fixedTransactions,
  name: r'fixedTransactionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$fixedTransactionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FixedTransactionsRef
    = AutoDisposeStreamProviderRef<List<AppTransaction>>;
String _$projectedTransactionsHash() =>
    r'4b22a1a87803dde01b6d069dc0394d025f9a540b';

/// See also [projectedTransactions].
@ProviderFor(projectedTransactions)
final projectedTransactionsProvider =
    AutoDisposeProvider<List<AppTransaction>>.internal(
  projectedTransactions,
  name: r'projectedTransactionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$projectedTransactionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ProjectedTransactionsRef = AutoDisposeProviderRef<List<AppTransaction>>;
String _$transactionsNotifierHash() =>
    r'358fdc918dc9cee280abc0a5c911bf101e021555';

/// See also [TransactionsNotifier].
@ProviderFor(TransactionsNotifier)
final transactionsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<TransactionsNotifier, void>.internal(
  TransactionsNotifier.new,
  name: r'transactionsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$transactionsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TransactionsNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
