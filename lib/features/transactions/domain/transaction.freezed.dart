// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Recurrence _$RecurrenceFromJson(Map<String, dynamic> json) {
  return _Recurrence.fromJson(json);
}

/// @nodoc
mixin _$Recurrence {
  RecurrencePeriod get period => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;
  String? get groupId => throw _privateConstructorUsedError;

  /// Serializes this Recurrence to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Recurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecurrenceCopyWith<Recurrence> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecurrenceCopyWith<$Res> {
  factory $RecurrenceCopyWith(
          Recurrence value, $Res Function(Recurrence) then) =
      _$RecurrenceCopyWithImpl<$Res, Recurrence>;
  @useResult
  $Res call({RecurrencePeriod period, DateTime? endDate, String? groupId});
}

/// @nodoc
class _$RecurrenceCopyWithImpl<$Res, $Val extends Recurrence>
    implements $RecurrenceCopyWith<$Res> {
  _$RecurrenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Recurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = null,
    Object? endDate = freezed,
    Object? groupId = freezed,
  }) {
    return _then(_value.copyWith(
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as RecurrencePeriod,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      groupId: freezed == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecurrenceImplCopyWith<$Res>
    implements $RecurrenceCopyWith<$Res> {
  factory _$$RecurrenceImplCopyWith(
          _$RecurrenceImpl value, $Res Function(_$RecurrenceImpl) then) =
      __$$RecurrenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RecurrencePeriod period, DateTime? endDate, String? groupId});
}

/// @nodoc
class __$$RecurrenceImplCopyWithImpl<$Res>
    extends _$RecurrenceCopyWithImpl<$Res, _$RecurrenceImpl>
    implements _$$RecurrenceImplCopyWith<$Res> {
  __$$RecurrenceImplCopyWithImpl(
      _$RecurrenceImpl _value, $Res Function(_$RecurrenceImpl) _then)
      : super(_value, _then);

  /// Create a copy of Recurrence
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? period = null,
    Object? endDate = freezed,
    Object? groupId = freezed,
  }) {
    return _then(_$RecurrenceImpl(
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as RecurrencePeriod,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      groupId: freezed == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecurrenceImpl implements _Recurrence {
  _$RecurrenceImpl({required this.period, this.endDate, this.groupId});

  factory _$RecurrenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecurrenceImplFromJson(json);

  @override
  final RecurrencePeriod period;
  @override
  final DateTime? endDate;
  @override
  final String? groupId;

  @override
  String toString() {
    return 'Recurrence(period: $period, endDate: $endDate, groupId: $groupId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecurrenceImpl &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.groupId, groupId) || other.groupId == groupId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, period, endDate, groupId);

  /// Create a copy of Recurrence
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecurrenceImplCopyWith<_$RecurrenceImpl> get copyWith =>
      __$$RecurrenceImplCopyWithImpl<_$RecurrenceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecurrenceImplToJson(
      this,
    );
  }
}

abstract class _Recurrence implements Recurrence {
  factory _Recurrence(
      {required final RecurrencePeriod period,
      final DateTime? endDate,
      final String? groupId}) = _$RecurrenceImpl;

  factory _Recurrence.fromJson(Map<String, dynamic> json) =
      _$RecurrenceImpl.fromJson;

  @override
  RecurrencePeriod get period;
  @override
  DateTime? get endDate;
  @override
  String? get groupId;

  /// Create a copy of Recurrence
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecurrenceImplCopyWith<_$RecurrenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AppTransaction _$AppTransactionFromJson(Map<String, dynamic> json) {
  return _AppTransaction.fromJson(json);
}

/// @nodoc
mixin _$AppTransaction {
  String get id => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get accountId => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get toAccountId => throw _privateConstructorUsedError;
  String? get creditCardId => throw _privateConstructorUsedError;
  Recurrence? get recurrence => throw _privateConstructorUsedError;
  bool get isFixed => throw _privateConstructorUsedError;
  bool get isPaid => throw _privateConstructorUsedError;

  /// Serializes this AppTransaction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppTransactionCopyWith<AppTransaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppTransactionCopyWith<$Res> {
  factory $AppTransactionCopyWith(
          AppTransaction value, $Res Function(AppTransaction) then) =
      _$AppTransactionCopyWithImpl<$Res, AppTransaction>;
  @useResult
  $Res call(
      {String id,
      TransactionType type,
      double amount,
      String description,
      DateTime date,
      String accountId,
      String? categoryId,
      String? toAccountId,
      String? creditCardId,
      Recurrence? recurrence,
      bool isFixed,
      bool isPaid});

  $RecurrenceCopyWith<$Res>? get recurrence;
}

/// @nodoc
class _$AppTransactionCopyWithImpl<$Res, $Val extends AppTransaction>
    implements $AppTransactionCopyWith<$Res> {
  _$AppTransactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? amount = null,
    Object? description = null,
    Object? date = null,
    Object? accountId = null,
    Object? categoryId = freezed,
    Object? toAccountId = freezed,
    Object? creditCardId = freezed,
    Object? recurrence = freezed,
    Object? isFixed = null,
    Object? isPaid = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accountId: null == accountId
          ? _value.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      toAccountId: freezed == toAccountId
          ? _value.toAccountId
          : toAccountId // ignore: cast_nullable_to_non_nullable
              as String?,
      creditCardId: freezed == creditCardId
          ? _value.creditCardId
          : creditCardId // ignore: cast_nullable_to_non_nullable
              as String?,
      recurrence: freezed == recurrence
          ? _value.recurrence
          : recurrence // ignore: cast_nullable_to_non_nullable
              as Recurrence?,
      isFixed: null == isFixed
          ? _value.isFixed
          : isFixed // ignore: cast_nullable_to_non_nullable
              as bool,
      isPaid: null == isPaid
          ? _value.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of AppTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RecurrenceCopyWith<$Res>? get recurrence {
    if (_value.recurrence == null) {
      return null;
    }

    return $RecurrenceCopyWith<$Res>(_value.recurrence!, (value) {
      return _then(_value.copyWith(recurrence: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AppTransactionImplCopyWith<$Res>
    implements $AppTransactionCopyWith<$Res> {
  factory _$$AppTransactionImplCopyWith(_$AppTransactionImpl value,
          $Res Function(_$AppTransactionImpl) then) =
      __$$AppTransactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      TransactionType type,
      double amount,
      String description,
      DateTime date,
      String accountId,
      String? categoryId,
      String? toAccountId,
      String? creditCardId,
      Recurrence? recurrence,
      bool isFixed,
      bool isPaid});

  @override
  $RecurrenceCopyWith<$Res>? get recurrence;
}

/// @nodoc
class __$$AppTransactionImplCopyWithImpl<$Res>
    extends _$AppTransactionCopyWithImpl<$Res, _$AppTransactionImpl>
    implements _$$AppTransactionImplCopyWith<$Res> {
  __$$AppTransactionImplCopyWithImpl(
      _$AppTransactionImpl _value, $Res Function(_$AppTransactionImpl) _then)
      : super(_value, _then);

  /// Create a copy of AppTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? amount = null,
    Object? description = null,
    Object? date = null,
    Object? accountId = null,
    Object? categoryId = freezed,
    Object? toAccountId = freezed,
    Object? creditCardId = freezed,
    Object? recurrence = freezed,
    Object? isFixed = null,
    Object? isPaid = null,
  }) {
    return _then(_$AppTransactionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      accountId: null == accountId
          ? _value.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      toAccountId: freezed == toAccountId
          ? _value.toAccountId
          : toAccountId // ignore: cast_nullable_to_non_nullable
              as String?,
      creditCardId: freezed == creditCardId
          ? _value.creditCardId
          : creditCardId // ignore: cast_nullable_to_non_nullable
              as String?,
      recurrence: freezed == recurrence
          ? _value.recurrence
          : recurrence // ignore: cast_nullable_to_non_nullable
              as Recurrence?,
      isFixed: null == isFixed
          ? _value.isFixed
          : isFixed // ignore: cast_nullable_to_non_nullable
              as bool,
      isPaid: null == isPaid
          ? _value.isPaid
          : isPaid // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppTransactionImpl implements _AppTransaction {
  _$AppTransactionImpl(
      {required this.id,
      required this.type,
      required this.amount,
      required this.description,
      required this.date,
      required this.accountId,
      this.categoryId,
      this.toAccountId,
      this.creditCardId,
      this.recurrence,
      this.isFixed = false,
      this.isPaid = false});

  factory _$AppTransactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppTransactionImplFromJson(json);

  @override
  final String id;
  @override
  final TransactionType type;
  @override
  final double amount;
  @override
  final String description;
  @override
  final DateTime date;
  @override
  final String accountId;
  @override
  final String? categoryId;
  @override
  final String? toAccountId;
  @override
  final String? creditCardId;
  @override
  final Recurrence? recurrence;
  @override
  @JsonKey()
  final bool isFixed;
  @override
  @JsonKey()
  final bool isPaid;

  @override
  String toString() {
    return 'AppTransaction(id: $id, type: $type, amount: $amount, description: $description, date: $date, accountId: $accountId, categoryId: $categoryId, toAccountId: $toAccountId, creditCardId: $creditCardId, recurrence: $recurrence, isFixed: $isFixed, isPaid: $isPaid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppTransactionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId) &&
            (identical(other.creditCardId, creditCardId) ||
                other.creditCardId == creditCardId) &&
            (identical(other.recurrence, recurrence) ||
                other.recurrence == recurrence) &&
            (identical(other.isFixed, isFixed) || other.isFixed == isFixed) &&
            (identical(other.isPaid, isPaid) || other.isPaid == isPaid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      amount,
      description,
      date,
      accountId,
      categoryId,
      toAccountId,
      creditCardId,
      recurrence,
      isFixed,
      isPaid);

  /// Create a copy of AppTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppTransactionImplCopyWith<_$AppTransactionImpl> get copyWith =>
      __$$AppTransactionImplCopyWithImpl<_$AppTransactionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppTransactionImplToJson(
      this,
    );
  }
}

abstract class _AppTransaction implements AppTransaction {
  factory _AppTransaction(
      {required final String id,
      required final TransactionType type,
      required final double amount,
      required final String description,
      required final DateTime date,
      required final String accountId,
      final String? categoryId,
      final String? toAccountId,
      final String? creditCardId,
      final Recurrence? recurrence,
      final bool isFixed,
      final bool isPaid}) = _$AppTransactionImpl;

  factory _AppTransaction.fromJson(Map<String, dynamic> json) =
      _$AppTransactionImpl.fromJson;

  @override
  String get id;
  @override
  TransactionType get type;
  @override
  double get amount;
  @override
  String get description;
  @override
  DateTime get date;
  @override
  String get accountId;
  @override
  String? get categoryId;
  @override
  String? get toAccountId;
  @override
  String? get creditCardId;
  @override
  Recurrence? get recurrence;
  @override
  bool get isFixed;
  @override
  bool get isPaid;

  /// Create a copy of AppTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppTransactionImplCopyWith<_$AppTransactionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
