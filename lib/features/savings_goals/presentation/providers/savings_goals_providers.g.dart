// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'savings_goals_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$savingsGoalsHash() => r'09cecbdbea45dc42e163d9561dbff582dd4a77d3';

/// See also [savingsGoals].
@ProviderFor(savingsGoals)
final savingsGoalsProvider =
    AutoDisposeStreamProvider<List<SavingsGoal>>.internal(
  savingsGoals,
  name: r'savingsGoalsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$savingsGoalsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SavingsGoalsRef = AutoDisposeStreamProviderRef<List<SavingsGoal>>;
String _$savingsGoalsNotifierHash() =>
    r'b374967518fce9669adef3fb263ff4df49e275c8';

/// See also [SavingsGoalsNotifier].
@ProviderFor(SavingsGoalsNotifier)
final savingsGoalsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<SavingsGoalsNotifier, void>.internal(
  SavingsGoalsNotifier.new,
  name: r'savingsGoalsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$savingsGoalsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SavingsGoalsNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
