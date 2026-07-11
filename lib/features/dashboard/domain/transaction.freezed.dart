// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Transaction {

 String get id;@JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson) DateTime get transactionDate;@JsonKey(name: "invoice_number") String get invoiceNumber;@JsonKey(name: "total_amount") double get totalAmount;@JsonKey(name: "amount_paid") double get amountPaid;@JsonKey(name: "typed_discount") double get typedDiscount;@JsonKey(name: "item_count") int get itemCount;@JsonKey(name: "payment_method") PaymentMethod get paymentMethod;
/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCopyWith<Transaction> get copyWith => _$TransactionCopyWithImpl<Transaction>(this as Transaction, _$identity);

  /// Serializes this Transaction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Transaction&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,transactionDate,invoiceNumber,totalAmount,amountPaid,typedDiscount,itemCount,paymentMethod);

@override
String toString() {
  return 'Transaction(id: $id, transactionDate: $transactionDate, invoiceNumber: $invoiceNumber, totalAmount: $totalAmount, amountPaid: $amountPaid, typedDiscount: $typedDiscount, itemCount: $itemCount, paymentMethod: $paymentMethod)';
}


}

/// @nodoc
abstract mixin class $TransactionCopyWith<$Res>  {
  factory $TransactionCopyWith(Transaction value, $Res Function(Transaction) _then) = _$TransactionCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson) DateTime transactionDate,@JsonKey(name: "invoice_number") String invoiceNumber,@JsonKey(name: "total_amount") double totalAmount,@JsonKey(name: "amount_paid") double amountPaid,@JsonKey(name: "typed_discount") double typedDiscount,@JsonKey(name: "item_count") int itemCount,@JsonKey(name: "payment_method") PaymentMethod paymentMethod
});




}
/// @nodoc
class _$TransactionCopyWithImpl<$Res>
    implements $TransactionCopyWith<$Res> {
  _$TransactionCopyWithImpl(this._self, this._then);

  final Transaction _self;
  final $Res Function(Transaction) _then;

/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? transactionDate = null,Object? invoiceNumber = null,Object? totalAmount = null,Object? amountPaid = null,Object? typedDiscount = null,Object? itemCount = null,Object? paymentMethod = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,
  ));
}

}


/// Adds pattern-matching-related methods to [Transaction].
extension TransactionPatterns on Transaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Transaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Transaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Transaction value)  $default,){
final _that = this;
switch (_that) {
case _Transaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Transaction value)?  $default,){
final _that = this;
switch (_that) {
case _Transaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson)  DateTime transactionDate, @JsonKey(name: "invoice_number")  String invoiceNumber, @JsonKey(name: "total_amount")  double totalAmount, @JsonKey(name: "amount_paid")  double amountPaid, @JsonKey(name: "typed_discount")  double typedDiscount, @JsonKey(name: "item_count")  int itemCount, @JsonKey(name: "payment_method")  PaymentMethod paymentMethod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Transaction() when $default != null:
return $default(_that.id,_that.transactionDate,_that.invoiceNumber,_that.totalAmount,_that.amountPaid,_that.typedDiscount,_that.itemCount,_that.paymentMethod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson)  DateTime transactionDate, @JsonKey(name: "invoice_number")  String invoiceNumber, @JsonKey(name: "total_amount")  double totalAmount, @JsonKey(name: "amount_paid")  double amountPaid, @JsonKey(name: "typed_discount")  double typedDiscount, @JsonKey(name: "item_count")  int itemCount, @JsonKey(name: "payment_method")  PaymentMethod paymentMethod)  $default,) {final _that = this;
switch (_that) {
case _Transaction():
return $default(_that.id,_that.transactionDate,_that.invoiceNumber,_that.totalAmount,_that.amountPaid,_that.typedDiscount,_that.itemCount,_that.paymentMethod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson)  DateTime transactionDate, @JsonKey(name: "invoice_number")  String invoiceNumber, @JsonKey(name: "total_amount")  double totalAmount, @JsonKey(name: "amount_paid")  double amountPaid, @JsonKey(name: "typed_discount")  double typedDiscount, @JsonKey(name: "item_count")  int itemCount, @JsonKey(name: "payment_method")  PaymentMethod paymentMethod)?  $default,) {final _that = this;
switch (_that) {
case _Transaction() when $default != null:
return $default(_that.id,_that.transactionDate,_that.invoiceNumber,_that.totalAmount,_that.amountPaid,_that.typedDiscount,_that.itemCount,_that.paymentMethod);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Transaction implements Transaction {
   _Transaction({required this.id, @JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson) required this.transactionDate, @JsonKey(name: "invoice_number") required this.invoiceNumber, @JsonKey(name: "total_amount") required this.totalAmount, @JsonKey(name: "amount_paid") required this.amountPaid, @JsonKey(name: "typed_discount") required this.typedDiscount, @JsonKey(name: "item_count") required this.itemCount, @JsonKey(name: "payment_method") required this.paymentMethod});
  factory _Transaction.fromJson(Map<String, dynamic> json) => _$TransactionFromJson(json);

@override final  String id;
@override@JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson) final  DateTime transactionDate;
@override@JsonKey(name: "invoice_number") final  String invoiceNumber;
@override@JsonKey(name: "total_amount") final  double totalAmount;
@override@JsonKey(name: "amount_paid") final  double amountPaid;
@override@JsonKey(name: "typed_discount") final  double typedDiscount;
@override@JsonKey(name: "item_count") final  int itemCount;
@override@JsonKey(name: "payment_method") final  PaymentMethod paymentMethod;

/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCopyWith<_Transaction> get copyWith => __$TransactionCopyWithImpl<_Transaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Transaction&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,transactionDate,invoiceNumber,totalAmount,amountPaid,typedDiscount,itemCount,paymentMethod);

@override
String toString() {
  return 'Transaction(id: $id, transactionDate: $transactionDate, invoiceNumber: $invoiceNumber, totalAmount: $totalAmount, amountPaid: $amountPaid, typedDiscount: $typedDiscount, itemCount: $itemCount, paymentMethod: $paymentMethod)';
}


}

/// @nodoc
abstract mixin class _$TransactionCopyWith<$Res> implements $TransactionCopyWith<$Res> {
  factory _$TransactionCopyWith(_Transaction value, $Res Function(_Transaction) _then) = __$TransactionCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: "transaction_date", fromJson: parseDateTimeFromJson) DateTime transactionDate,@JsonKey(name: "invoice_number") String invoiceNumber,@JsonKey(name: "total_amount") double totalAmount,@JsonKey(name: "amount_paid") double amountPaid,@JsonKey(name: "typed_discount") double typedDiscount,@JsonKey(name: "item_count") int itemCount,@JsonKey(name: "payment_method") PaymentMethod paymentMethod
});




}
/// @nodoc
class __$TransactionCopyWithImpl<$Res>
    implements _$TransactionCopyWith<$Res> {
  __$TransactionCopyWithImpl(this._self, this._then);

  final _Transaction _self;
  final $Res Function(_Transaction) _then;

/// Create a copy of Transaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? transactionDate = null,Object? invoiceNumber = null,Object? totalAmount = null,Object? amountPaid = null,Object? typedDiscount = null,Object? itemCount = null,Object? paymentMethod = null,}) {
  return _then(_Transaction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,
  ));
}


}

// dart format on
