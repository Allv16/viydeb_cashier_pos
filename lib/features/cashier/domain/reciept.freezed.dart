// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reciept.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Reciept {

@JsonKey(name: 'transaction_id') String get transactionId;@JsonKey(name: 'invoice_number') String get invoiceNumber;@JsonKey(name: 'total_amount') double get totalAmount;@JsonKey(name: 'amount_paid') double get amountPaid; double get change;@JsonKey(name: 'typed_discount') double get typedDiscount;@JsonKey(name: 'store_name') String get storeName;@JsonKey(name: 'transaction_date') DateTime get transactionDate;@JsonKey(name: 'sub_total') double get subTotal;@JsonKey(name: 'line_items') List<RecieptLineItems> get lineItems;@JsonKey(name: 'return') Return? get returnData;@JsonKey(name: 'payment_method') PaymentMethod get paymentMethod;@JsonKey(name: 'rounding') double get rounding;@JsonKey(name: 'member') Member? get member;
/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecieptCopyWith<Reciept> get copyWith => _$RecieptCopyWithImpl<Reciept>(this as Reciept, _$identity);

  /// Serializes this Reciept to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Reciept&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.change, change) || other.change == change)&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.storeName, storeName) || other.storeName == storeName)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&const DeepCollectionEquality().equals(other.lineItems, lineItems)&&(identical(other.returnData, returnData) || other.returnData == returnData)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.rounding, rounding) || other.rounding == rounding)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionId,invoiceNumber,totalAmount,amountPaid,change,typedDiscount,storeName,transactionDate,subTotal,const DeepCollectionEquality().hash(lineItems),returnData,paymentMethod,rounding,member);

@override
String toString() {
  return 'Reciept(transactionId: $transactionId, invoiceNumber: $invoiceNumber, totalAmount: $totalAmount, amountPaid: $amountPaid, change: $change, typedDiscount: $typedDiscount, storeName: $storeName, transactionDate: $transactionDate, subTotal: $subTotal, lineItems: $lineItems, returnData: $returnData, paymentMethod: $paymentMethod, rounding: $rounding, member: $member)';
}


}

/// @nodoc
abstract mixin class $RecieptCopyWith<$Res>  {
  factory $RecieptCopyWith(Reciept value, $Res Function(Reciept) _then) = _$RecieptCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'transaction_id') String transactionId,@JsonKey(name: 'invoice_number') String invoiceNumber,@JsonKey(name: 'total_amount') double totalAmount,@JsonKey(name: 'amount_paid') double amountPaid, double change,@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'store_name') String storeName,@JsonKey(name: 'transaction_date') DateTime transactionDate,@JsonKey(name: 'sub_total') double subTotal,@JsonKey(name: 'line_items') List<RecieptLineItems> lineItems,@JsonKey(name: 'return') Return? returnData,@JsonKey(name: 'payment_method') PaymentMethod paymentMethod,@JsonKey(name: 'rounding') double rounding,@JsonKey(name: 'member') Member? member
});


$ReturnCopyWith<$Res>? get returnData;$MemberCopyWith<$Res>? get member;

}
/// @nodoc
class _$RecieptCopyWithImpl<$Res>
    implements $RecieptCopyWith<$Res> {
  _$RecieptCopyWithImpl(this._self, this._then);

  final Reciept _self;
  final $Res Function(Reciept) _then;

/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionId = null,Object? invoiceNumber = null,Object? totalAmount = null,Object? amountPaid = null,Object? change = null,Object? typedDiscount = null,Object? storeName = null,Object? transactionDate = null,Object? subTotal = null,Object? lineItems = null,Object? returnData = freezed,Object? paymentMethod = null,Object? rounding = null,Object? member = freezed,}) {
  return _then(_self.copyWith(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as double,typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,storeName: null == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,lineItems: null == lineItems ? _self.lineItems : lineItems // ignore: cast_nullable_to_non_nullable
as List<RecieptLineItems>,returnData: freezed == returnData ? _self.returnData : returnData // ignore: cast_nullable_to_non_nullable
as Return?,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}
/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnCopyWith<$Res>? get returnData {
    if (_self.returnData == null) {
    return null;
  }

  return $ReturnCopyWith<$Res>(_self.returnData!, (value) {
    return _then(_self.copyWith(returnData: value));
  });
}/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberCopyWith<$Res>? get member {
    if (_self.member == null) {
    return null;
  }

  return $MemberCopyWith<$Res>(_self.member!, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}


/// Adds pattern-matching-related methods to [Reciept].
extension RecieptPatterns on Reciept {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Reciept value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Reciept() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Reciept value)  $default,){
final _that = this;
switch (_that) {
case _Reciept():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Reciept value)?  $default,){
final _that = this;
switch (_that) {
case _Reciept() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'transaction_id')  String transactionId, @JsonKey(name: 'invoice_number')  String invoiceNumber, @JsonKey(name: 'total_amount')  double totalAmount, @JsonKey(name: 'amount_paid')  double amountPaid,  double change, @JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'store_name')  String storeName, @JsonKey(name: 'transaction_date')  DateTime transactionDate, @JsonKey(name: 'sub_total')  double subTotal, @JsonKey(name: 'line_items')  List<RecieptLineItems> lineItems, @JsonKey(name: 'return')  Return? returnData, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'member')  Member? member)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Reciept() when $default != null:
return $default(_that.transactionId,_that.invoiceNumber,_that.totalAmount,_that.amountPaid,_that.change,_that.typedDiscount,_that.storeName,_that.transactionDate,_that.subTotal,_that.lineItems,_that.returnData,_that.paymentMethod,_that.rounding,_that.member);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'transaction_id')  String transactionId, @JsonKey(name: 'invoice_number')  String invoiceNumber, @JsonKey(name: 'total_amount')  double totalAmount, @JsonKey(name: 'amount_paid')  double amountPaid,  double change, @JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'store_name')  String storeName, @JsonKey(name: 'transaction_date')  DateTime transactionDate, @JsonKey(name: 'sub_total')  double subTotal, @JsonKey(name: 'line_items')  List<RecieptLineItems> lineItems, @JsonKey(name: 'return')  Return? returnData, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'member')  Member? member)  $default,) {final _that = this;
switch (_that) {
case _Reciept():
return $default(_that.transactionId,_that.invoiceNumber,_that.totalAmount,_that.amountPaid,_that.change,_that.typedDiscount,_that.storeName,_that.transactionDate,_that.subTotal,_that.lineItems,_that.returnData,_that.paymentMethod,_that.rounding,_that.member);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'transaction_id')  String transactionId, @JsonKey(name: 'invoice_number')  String invoiceNumber, @JsonKey(name: 'total_amount')  double totalAmount, @JsonKey(name: 'amount_paid')  double amountPaid,  double change, @JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'store_name')  String storeName, @JsonKey(name: 'transaction_date')  DateTime transactionDate, @JsonKey(name: 'sub_total')  double subTotal, @JsonKey(name: 'line_items')  List<RecieptLineItems> lineItems, @JsonKey(name: 'return')  Return? returnData, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'member')  Member? member)?  $default,) {final _that = this;
switch (_that) {
case _Reciept() when $default != null:
return $default(_that.transactionId,_that.invoiceNumber,_that.totalAmount,_that.amountPaid,_that.change,_that.typedDiscount,_that.storeName,_that.transactionDate,_that.subTotal,_that.lineItems,_that.returnData,_that.paymentMethod,_that.rounding,_that.member);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Reciept implements Reciept {
   _Reciept({@JsonKey(name: 'transaction_id') required this.transactionId, @JsonKey(name: 'invoice_number') required this.invoiceNumber, @JsonKey(name: 'total_amount') required this.totalAmount, @JsonKey(name: 'amount_paid') required this.amountPaid, required this.change, @JsonKey(name: 'typed_discount') required this.typedDiscount, @JsonKey(name: 'store_name') required this.storeName, @JsonKey(name: 'transaction_date') required this.transactionDate, @JsonKey(name: 'sub_total') required this.subTotal, @JsonKey(name: 'line_items') required final  List<RecieptLineItems> lineItems, @JsonKey(name: 'return') this.returnData, @JsonKey(name: 'payment_method') required this.paymentMethod, @JsonKey(name: 'rounding') required this.rounding, @JsonKey(name: 'member') this.member}): _lineItems = lineItems;
  factory _Reciept.fromJson(Map<String, dynamic> json) => _$RecieptFromJson(json);

@override@JsonKey(name: 'transaction_id') final  String transactionId;
@override@JsonKey(name: 'invoice_number') final  String invoiceNumber;
@override@JsonKey(name: 'total_amount') final  double totalAmount;
@override@JsonKey(name: 'amount_paid') final  double amountPaid;
@override final  double change;
@override@JsonKey(name: 'typed_discount') final  double typedDiscount;
@override@JsonKey(name: 'store_name') final  String storeName;
@override@JsonKey(name: 'transaction_date') final  DateTime transactionDate;
@override@JsonKey(name: 'sub_total') final  double subTotal;
 final  List<RecieptLineItems> _lineItems;
@override@JsonKey(name: 'line_items') List<RecieptLineItems> get lineItems {
  if (_lineItems is EqualUnmodifiableListView) return _lineItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lineItems);
}

@override@JsonKey(name: 'return') final  Return? returnData;
@override@JsonKey(name: 'payment_method') final  PaymentMethod paymentMethod;
@override@JsonKey(name: 'rounding') final  double rounding;
@override@JsonKey(name: 'member') final  Member? member;

/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecieptCopyWith<_Reciept> get copyWith => __$RecieptCopyWithImpl<_Reciept>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecieptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reciept&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.change, change) || other.change == change)&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.storeName, storeName) || other.storeName == storeName)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&const DeepCollectionEquality().equals(other._lineItems, _lineItems)&&(identical(other.returnData, returnData) || other.returnData == returnData)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.rounding, rounding) || other.rounding == rounding)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionId,invoiceNumber,totalAmount,amountPaid,change,typedDiscount,storeName,transactionDate,subTotal,const DeepCollectionEquality().hash(_lineItems),returnData,paymentMethod,rounding,member);

@override
String toString() {
  return 'Reciept(transactionId: $transactionId, invoiceNumber: $invoiceNumber, totalAmount: $totalAmount, amountPaid: $amountPaid, change: $change, typedDiscount: $typedDiscount, storeName: $storeName, transactionDate: $transactionDate, subTotal: $subTotal, lineItems: $lineItems, returnData: $returnData, paymentMethod: $paymentMethod, rounding: $rounding, member: $member)';
}


}

/// @nodoc
abstract mixin class _$RecieptCopyWith<$Res> implements $RecieptCopyWith<$Res> {
  factory _$RecieptCopyWith(_Reciept value, $Res Function(_Reciept) _then) = __$RecieptCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'transaction_id') String transactionId,@JsonKey(name: 'invoice_number') String invoiceNumber,@JsonKey(name: 'total_amount') double totalAmount,@JsonKey(name: 'amount_paid') double amountPaid, double change,@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'store_name') String storeName,@JsonKey(name: 'transaction_date') DateTime transactionDate,@JsonKey(name: 'sub_total') double subTotal,@JsonKey(name: 'line_items') List<RecieptLineItems> lineItems,@JsonKey(name: 'return') Return? returnData,@JsonKey(name: 'payment_method') PaymentMethod paymentMethod,@JsonKey(name: 'rounding') double rounding,@JsonKey(name: 'member') Member? member
});


@override $ReturnCopyWith<$Res>? get returnData;@override $MemberCopyWith<$Res>? get member;

}
/// @nodoc
class __$RecieptCopyWithImpl<$Res>
    implements _$RecieptCopyWith<$Res> {
  __$RecieptCopyWithImpl(this._self, this._then);

  final _Reciept _self;
  final $Res Function(_Reciept) _then;

/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionId = null,Object? invoiceNumber = null,Object? totalAmount = null,Object? amountPaid = null,Object? change = null,Object? typedDiscount = null,Object? storeName = null,Object? transactionDate = null,Object? subTotal = null,Object? lineItems = null,Object? returnData = freezed,Object? paymentMethod = null,Object? rounding = null,Object? member = freezed,}) {
  return _then(_Reciept(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as double,typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,storeName: null == storeName ? _self.storeName : storeName // ignore: cast_nullable_to_non_nullable
as String,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,lineItems: null == lineItems ? _self._lineItems : lineItems // ignore: cast_nullable_to_non_nullable
as List<RecieptLineItems>,returnData: freezed == returnData ? _self.returnData : returnData // ignore: cast_nullable_to_non_nullable
as Return?,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}

/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnCopyWith<$Res>? get returnData {
    if (_self.returnData == null) {
    return null;
  }

  return $ReturnCopyWith<$Res>(_self.returnData!, (value) {
    return _then(_self.copyWith(returnData: value));
  });
}/// Create a copy of Reciept
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberCopyWith<$Res>? get member {
    if (_self.member == null) {
    return null;
  }

  return $MemberCopyWith<$Res>(_self.member!, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}

// dart format on
