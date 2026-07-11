// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardSummary {

@JsonKey(name: "transaction_summary") TransactionSummary get transactionSummary;@JsonKey(name: "expense_summary") ExpenseSummary get expenseSummary;@JsonKey(name: "return_summary") ReturnSummary get returnSummary;@JsonKey(name: "net_income_by_cash") double get netIncomeByCash;
/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardSummaryCopyWith<DashboardSummary> get copyWith => _$DashboardSummaryCopyWithImpl<DashboardSummary>(this as DashboardSummary, _$identity);

  /// Serializes this DashboardSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardSummary&&(identical(other.transactionSummary, transactionSummary) || other.transactionSummary == transactionSummary)&&(identical(other.expenseSummary, expenseSummary) || other.expenseSummary == expenseSummary)&&(identical(other.returnSummary, returnSummary) || other.returnSummary == returnSummary)&&(identical(other.netIncomeByCash, netIncomeByCash) || other.netIncomeByCash == netIncomeByCash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionSummary,expenseSummary,returnSummary,netIncomeByCash);

@override
String toString() {
  return 'DashboardSummary(transactionSummary: $transactionSummary, expenseSummary: $expenseSummary, returnSummary: $returnSummary, netIncomeByCash: $netIncomeByCash)';
}


}

/// @nodoc
abstract mixin class $DashboardSummaryCopyWith<$Res>  {
  factory $DashboardSummaryCopyWith(DashboardSummary value, $Res Function(DashboardSummary) _then) = _$DashboardSummaryCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "transaction_summary") TransactionSummary transactionSummary,@JsonKey(name: "expense_summary") ExpenseSummary expenseSummary,@JsonKey(name: "return_summary") ReturnSummary returnSummary,@JsonKey(name: "net_income_by_cash") double netIncomeByCash
});


$TransactionSummaryCopyWith<$Res> get transactionSummary;$ExpenseSummaryCopyWith<$Res> get expenseSummary;$ReturnSummaryCopyWith<$Res> get returnSummary;

}
/// @nodoc
class _$DashboardSummaryCopyWithImpl<$Res>
    implements $DashboardSummaryCopyWith<$Res> {
  _$DashboardSummaryCopyWithImpl(this._self, this._then);

  final DashboardSummary _self;
  final $Res Function(DashboardSummary) _then;

/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionSummary = null,Object? expenseSummary = null,Object? returnSummary = null,Object? netIncomeByCash = null,}) {
  return _then(_self.copyWith(
transactionSummary: null == transactionSummary ? _self.transactionSummary : transactionSummary // ignore: cast_nullable_to_non_nullable
as TransactionSummary,expenseSummary: null == expenseSummary ? _self.expenseSummary : expenseSummary // ignore: cast_nullable_to_non_nullable
as ExpenseSummary,returnSummary: null == returnSummary ? _self.returnSummary : returnSummary // ignore: cast_nullable_to_non_nullable
as ReturnSummary,netIncomeByCash: null == netIncomeByCash ? _self.netIncomeByCash : netIncomeByCash // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionSummaryCopyWith<$Res> get transactionSummary {
  
  return $TransactionSummaryCopyWith<$Res>(_self.transactionSummary, (value) {
    return _then(_self.copyWith(transactionSummary: value));
  });
}/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseSummaryCopyWith<$Res> get expenseSummary {
  
  return $ExpenseSummaryCopyWith<$Res>(_self.expenseSummary, (value) {
    return _then(_self.copyWith(expenseSummary: value));
  });
}/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnSummaryCopyWith<$Res> get returnSummary {
  
  return $ReturnSummaryCopyWith<$Res>(_self.returnSummary, (value) {
    return _then(_self.copyWith(returnSummary: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardSummary].
extension DashboardSummaryPatterns on DashboardSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardSummary value)  $default,){
final _that = this;
switch (_that) {
case _DashboardSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardSummary value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "transaction_summary")  TransactionSummary transactionSummary, @JsonKey(name: "expense_summary")  ExpenseSummary expenseSummary, @JsonKey(name: "return_summary")  ReturnSummary returnSummary, @JsonKey(name: "net_income_by_cash")  double netIncomeByCash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardSummary() when $default != null:
return $default(_that.transactionSummary,_that.expenseSummary,_that.returnSummary,_that.netIncomeByCash);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "transaction_summary")  TransactionSummary transactionSummary, @JsonKey(name: "expense_summary")  ExpenseSummary expenseSummary, @JsonKey(name: "return_summary")  ReturnSummary returnSummary, @JsonKey(name: "net_income_by_cash")  double netIncomeByCash)  $default,) {final _that = this;
switch (_that) {
case _DashboardSummary():
return $default(_that.transactionSummary,_that.expenseSummary,_that.returnSummary,_that.netIncomeByCash);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "transaction_summary")  TransactionSummary transactionSummary, @JsonKey(name: "expense_summary")  ExpenseSummary expenseSummary, @JsonKey(name: "return_summary")  ReturnSummary returnSummary, @JsonKey(name: "net_income_by_cash")  double netIncomeByCash)?  $default,) {final _that = this;
switch (_that) {
case _DashboardSummary() when $default != null:
return $default(_that.transactionSummary,_that.expenseSummary,_that.returnSummary,_that.netIncomeByCash);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardSummary implements DashboardSummary {
   _DashboardSummary({@JsonKey(name: "transaction_summary") required this.transactionSummary, @JsonKey(name: "expense_summary") required this.expenseSummary, @JsonKey(name: "return_summary") required this.returnSummary, @JsonKey(name: "net_income_by_cash") required this.netIncomeByCash});
  factory _DashboardSummary.fromJson(Map<String, dynamic> json) => _$DashboardSummaryFromJson(json);

@override@JsonKey(name: "transaction_summary") final  TransactionSummary transactionSummary;
@override@JsonKey(name: "expense_summary") final  ExpenseSummary expenseSummary;
@override@JsonKey(name: "return_summary") final  ReturnSummary returnSummary;
@override@JsonKey(name: "net_income_by_cash") final  double netIncomeByCash;

/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardSummaryCopyWith<_DashboardSummary> get copyWith => __$DashboardSummaryCopyWithImpl<_DashboardSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardSummary&&(identical(other.transactionSummary, transactionSummary) || other.transactionSummary == transactionSummary)&&(identical(other.expenseSummary, expenseSummary) || other.expenseSummary == expenseSummary)&&(identical(other.returnSummary, returnSummary) || other.returnSummary == returnSummary)&&(identical(other.netIncomeByCash, netIncomeByCash) || other.netIncomeByCash == netIncomeByCash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionSummary,expenseSummary,returnSummary,netIncomeByCash);

@override
String toString() {
  return 'DashboardSummary(transactionSummary: $transactionSummary, expenseSummary: $expenseSummary, returnSummary: $returnSummary, netIncomeByCash: $netIncomeByCash)';
}


}

/// @nodoc
abstract mixin class _$DashboardSummaryCopyWith<$Res> implements $DashboardSummaryCopyWith<$Res> {
  factory _$DashboardSummaryCopyWith(_DashboardSummary value, $Res Function(_DashboardSummary) _then) = __$DashboardSummaryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "transaction_summary") TransactionSummary transactionSummary,@JsonKey(name: "expense_summary") ExpenseSummary expenseSummary,@JsonKey(name: "return_summary") ReturnSummary returnSummary,@JsonKey(name: "net_income_by_cash") double netIncomeByCash
});


@override $TransactionSummaryCopyWith<$Res> get transactionSummary;@override $ExpenseSummaryCopyWith<$Res> get expenseSummary;@override $ReturnSummaryCopyWith<$Res> get returnSummary;

}
/// @nodoc
class __$DashboardSummaryCopyWithImpl<$Res>
    implements _$DashboardSummaryCopyWith<$Res> {
  __$DashboardSummaryCopyWithImpl(this._self, this._then);

  final _DashboardSummary _self;
  final $Res Function(_DashboardSummary) _then;

/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionSummary = null,Object? expenseSummary = null,Object? returnSummary = null,Object? netIncomeByCash = null,}) {
  return _then(_DashboardSummary(
transactionSummary: null == transactionSummary ? _self.transactionSummary : transactionSummary // ignore: cast_nullable_to_non_nullable
as TransactionSummary,expenseSummary: null == expenseSummary ? _self.expenseSummary : expenseSummary // ignore: cast_nullable_to_non_nullable
as ExpenseSummary,returnSummary: null == returnSummary ? _self.returnSummary : returnSummary // ignore: cast_nullable_to_non_nullable
as ReturnSummary,netIncomeByCash: null == netIncomeByCash ? _self.netIncomeByCash : netIncomeByCash // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionSummaryCopyWith<$Res> get transactionSummary {
  
  return $TransactionSummaryCopyWith<$Res>(_self.transactionSummary, (value) {
    return _then(_self.copyWith(transactionSummary: value));
  });
}/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExpenseSummaryCopyWith<$Res> get expenseSummary {
  
  return $ExpenseSummaryCopyWith<$Res>(_self.expenseSummary, (value) {
    return _then(_self.copyWith(expenseSummary: value));
  });
}/// Create a copy of DashboardSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnSummaryCopyWith<$Res> get returnSummary {
  
  return $ReturnSummaryCopyWith<$Res>(_self.returnSummary, (value) {
    return _then(_self.copyWith(returnSummary: value));
  });
}
}

// dart format on
