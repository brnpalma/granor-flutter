// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_cards_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$creditCardsHash() => r'b02f95bec0d01cc1a7bb659a6b1b42219a7d40a6';

/// See also [creditCards].
@ProviderFor(creditCards)
final creditCardsProvider =
    AutoDisposeStreamProvider<List<AppCreditCard>>.internal(
  creditCards,
  name: r'creditCardsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$creditCardsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CreditCardsRef = AutoDisposeStreamProviderRef<List<AppCreditCard>>;
String _$creditCardsNotifierHash() =>
    r'abed291a38dbc59becfbbfc5a1a8c6fac6b58397';

/// See also [CreditCardsNotifier].
@ProviderFor(CreditCardsNotifier)
final creditCardsNotifierProvider =
    AutoDisposeAsyncNotifierProvider<CreditCardsNotifier, void>.internal(
  CreditCardsNotifier.new,
  name: r'creditCardsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$creditCardsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CreditCardsNotifier = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
