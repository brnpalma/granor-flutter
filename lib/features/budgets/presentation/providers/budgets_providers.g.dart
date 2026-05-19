// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budgets_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$budgetsHash() => r'44b1ebd84442bc78b77ce67bb2e75db8f5878294';

/// See also [budgets].
@ProviderFor(budgets)
final budgetsProvider = AutoDisposeStreamProvider<List<Budget>>.internal(
  budgets,
  name: r'budgetsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$budgetsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef BudgetsRef = AutoDisposeStreamProviderRef<List<Budget>>;
String _$budgetsNotifierHash() => r'1161189902b12ff1731f7b8cd09044c3f8c0347f';

/// See also [BudgetsNotifier].
@ProviderFor(BudgetsNotifier)
final budgetsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<BudgetsNotifier, void>.internal(
  BudgetsNotifier.new,
  name: r'budgetsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$budgetsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$BudgetsNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
