// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accounts_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$accountsHash() => r'970788a5387f58b1981df52e25a560bb14ca3e92';

/// See also [accounts].
@ProviderFor(accounts)
final accountsProvider = AutoDisposeStreamProvider<List<Account>>.internal(
  accounts,
  name: r'accountsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$accountsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AccountsRef = AutoDisposeStreamProviderRef<List<Account>>;
String _$accountsNotifierHash() => r'38e50f748022eba248ccbc952d3e4ee7decded8a';

/// See also [AccountsNotifier].
@ProviderFor(AccountsNotifier)
final accountsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<AccountsNotifier, void>.internal(
  AccountsNotifier.new,
  name: r'accountsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$accountsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AccountsNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
