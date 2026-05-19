// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AppCreditCard _$AppCreditCardFromJson(Map<String, dynamic> json) {
  return _AppCreditCard.fromJson(json);
}

/// @nodoc
mixin _$AppCreditCard {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get limit => throw _privateConstructorUsedError;
  int get closingDay => throw _privateConstructorUsedError;
  int get dueDay => throw _privateConstructorUsedError;
  String get defaultAccountId => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;

  /// Serializes this AppCreditCard to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AppCreditCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppCreditCardCopyWith<AppCreditCard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppCreditCardCopyWith<$Res> {
  factory $AppCreditCardCopyWith(
          AppCreditCard value, $Res Function(AppCreditCard) then) =
      _$AppCreditCardCopyWithImpl<$Res, AppCreditCard>;
  @useResult
  $Res call(
      {String id,
      String name,
      double limit,
      int closingDay,
      int dueDay,
      String defaultAccountId,
      String? color});
}

/// @nodoc
class _$AppCreditCardCopyWithImpl<$Res, $Val extends AppCreditCard>
    implements $AppCreditCardCopyWith<$Res> {
  _$AppCreditCardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppCreditCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? limit = null,
    Object? closingDay = null,
    Object? dueDay = null,
    Object? defaultAccountId = null,
    Object? color = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as double,
      closingDay: null == closingDay
          ? _value.closingDay
          : closingDay // ignore: cast_nullable_to_non_nullable
              as int,
      dueDay: null == dueDay
          ? _value.dueDay
          : dueDay // ignore: cast_nullable_to_non_nullable
              as int,
      defaultAccountId: null == defaultAccountId
          ? _value.defaultAccountId
          : defaultAccountId // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppCreditCardImplCopyWith<$Res>
    implements $AppCreditCardCopyWith<$Res> {
  factory _$$AppCreditCardImplCopyWith(
          _$AppCreditCardImpl value, $Res Function(_$AppCreditCardImpl) then) =
      __$$AppCreditCardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      double limit,
      int closingDay,
      int dueDay,
      String defaultAccountId,
      String? color});
}

/// @nodoc
class __$$AppCreditCardImplCopyWithImpl<$Res>
    extends _$AppCreditCardCopyWithImpl<$Res, _$AppCreditCardImpl>
    implements _$$AppCreditCardImplCopyWith<$Res> {
  __$$AppCreditCardImplCopyWithImpl(
      _$AppCreditCardImpl _value, $Res Function(_$AppCreditCardImpl) _then)
      : super(_value, _then);

  /// Create a copy of AppCreditCard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? limit = null,
    Object? closingDay = null,
    Object? dueDay = null,
    Object? defaultAccountId = null,
    Object? color = freezed,
  }) {
    return _then(_$AppCreditCardImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as double,
      closingDay: null == closingDay
          ? _value.closingDay
          : closingDay // ignore: cast_nullable_to_non_nullable
              as int,
      dueDay: null == dueDay
          ? _value.dueDay
          : dueDay // ignore: cast_nullable_to_non_nullable
              as int,
      defaultAccountId: null == defaultAccountId
          ? _value.defaultAccountId
          : defaultAccountId // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AppCreditCardImpl implements _AppCreditCard {
  _$AppCreditCardImpl(
      {required this.id,
      required this.name,
      required this.limit,
      required this.closingDay,
      required this.dueDay,
      required this.defaultAccountId,
      this.color});

  factory _$AppCreditCardImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppCreditCardImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final double limit;
  @override
  final int closingDay;
  @override
  final int dueDay;
  @override
  final String defaultAccountId;
  @override
  final String? color;

  @override
  String toString() {
    return 'AppCreditCard(id: $id, name: $name, limit: $limit, closingDay: $closingDay, dueDay: $dueDay, defaultAccountId: $defaultAccountId, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppCreditCardImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.closingDay, closingDay) ||
                other.closingDay == closingDay) &&
            (identical(other.dueDay, dueDay) || other.dueDay == dueDay) &&
            (identical(other.defaultAccountId, defaultAccountId) ||
                other.defaultAccountId == defaultAccountId) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, limit, closingDay,
      dueDay, defaultAccountId, color);

  /// Create a copy of AppCreditCard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppCreditCardImplCopyWith<_$AppCreditCardImpl> get copyWith =>
      __$$AppCreditCardImplCopyWithImpl<_$AppCreditCardImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppCreditCardImplToJson(
      this,
    );
  }
}

abstract class _AppCreditCard implements AppCreditCard {
  factory _AppCreditCard(
      {required final String id,
      required final String name,
      required final double limit,
      required final int closingDay,
      required final int dueDay,
      required final String defaultAccountId,
      final String? color}) = _$AppCreditCardImpl;

  factory _AppCreditCard.fromJson(Map<String, dynamic> json) =
      _$AppCreditCardImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  double get limit;
  @override
  int get closingDay;
  @override
  int get dueDay;
  @override
  String get defaultAccountId;
  @override
  String? get color;

  /// Create a copy of AppCreditCard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppCreditCardImplCopyWith<_$AppCreditCardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
