// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Return {

@JsonKey(name: "id") String get id;@JsonKey(name: 'date') DateTime get date;@JsonKey(name: 'total_returned_value') double get totalReturnedValue;@JsonKey(name: 'total_exchange_value') double get totalExchangeValue;@JsonKey(name: 'amount_paid') double get amountPaid;@JsonKey(name: 'return_line_items') List<ReturnLineItemConfirmation> get returnLineItems;@JsonKey(name: 'exchange_items') List<ExchangeItemConfirmation> get exchangeItems;@JsonKey(name: 'typed_discount') double get shopDiscount;@JsonKey(name: "invoice_number") String get invoiceNumber;@JsonKey(name: 'change') double get change;@JsonKey(name: 'deficit') double get deficit;@JsonKey(name: 'underpaid') double get underpaid;@JsonKey(name: 'rounding') double get rounding;@JsonKey(name: 'payment_method') PaymentMethod get paymentMethod;@JsonKey(name: 'transaction_id') String get transactionId;@JsonKey(name: 'member') Member? get member;
/// Create a copy of Return
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnCopyWith<Return> get copyWith => _$ReturnCopyWithImpl<Return>(this as Return, _$identity);

  /// Serializes this Return to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Return&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue)&&(identical(other.totalExchangeValue, totalExchangeValue) || other.totalExchangeValue == totalExchangeValue)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&const DeepCollectionEquality().equals(other.returnLineItems, returnLineItems)&&const DeepCollectionEquality().equals(other.exchangeItems, exchangeItems)&&(identical(other.shopDiscount, shopDiscount) || other.shopDiscount == shopDiscount)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.change, change) || other.change == change)&&(identical(other.deficit, deficit) || other.deficit == deficit)&&(identical(other.underpaid, underpaid) || other.underpaid == underpaid)&&(identical(other.rounding, rounding) || other.rounding == rounding)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,date,totalReturnedValue,totalExchangeValue,amountPaid,const DeepCollectionEquality().hash(returnLineItems),const DeepCollectionEquality().hash(exchangeItems),shopDiscount,invoiceNumber,change,deficit,underpaid,rounding,paymentMethod,transactionId,member);

@override
String toString() {
  return 'Return(id: $id, date: $date, totalReturnedValue: $totalReturnedValue, totalExchangeValue: $totalExchangeValue, amountPaid: $amountPaid, returnLineItems: $returnLineItems, exchangeItems: $exchangeItems, shopDiscount: $shopDiscount, invoiceNumber: $invoiceNumber, change: $change, deficit: $deficit, underpaid: $underpaid, rounding: $rounding, paymentMethod: $paymentMethod, transactionId: $transactionId, member: $member)';
}


}

/// @nodoc
abstract mixin class $ReturnCopyWith<$Res>  {
  factory $ReturnCopyWith(Return value, $Res Function(Return) _then) = _$ReturnCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "id") String id,@JsonKey(name: 'date') DateTime date,@JsonKey(name: 'total_returned_value') double totalReturnedValue,@JsonKey(name: 'total_exchange_value') double totalExchangeValue,@JsonKey(name: 'amount_paid') double amountPaid,@JsonKey(name: 'return_line_items') List<ReturnLineItemConfirmation> returnLineItems,@JsonKey(name: 'exchange_items') List<ExchangeItemConfirmation> exchangeItems,@JsonKey(name: 'typed_discount') double shopDiscount,@JsonKey(name: "invoice_number") String invoiceNumber,@JsonKey(name: 'change') double change,@JsonKey(name: 'deficit') double deficit,@JsonKey(name: 'underpaid') double underpaid,@JsonKey(name: 'rounding') double rounding,@JsonKey(name: 'payment_method') PaymentMethod paymentMethod,@JsonKey(name: 'transaction_id') String transactionId,@JsonKey(name: 'member') Member? member
});


$MemberCopyWith<$Res>? get member;

}
/// @nodoc
class _$ReturnCopyWithImpl<$Res>
    implements $ReturnCopyWith<$Res> {
  _$ReturnCopyWithImpl(this._self, this._then);

  final Return _self;
  final $Res Function(Return) _then;

/// Create a copy of Return
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? totalReturnedValue = null,Object? totalExchangeValue = null,Object? amountPaid = null,Object? returnLineItems = null,Object? exchangeItems = null,Object? shopDiscount = null,Object? invoiceNumber = null,Object? change = null,Object? deficit = null,Object? underpaid = null,Object? rounding = null,Object? paymentMethod = null,Object? transactionId = null,Object? member = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as double,totalExchangeValue: null == totalExchangeValue ? _self.totalExchangeValue : totalExchangeValue // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,returnLineItems: null == returnLineItems ? _self.returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItemConfirmation>,exchangeItems: null == exchangeItems ? _self.exchangeItems : exchangeItems // ignore: cast_nullable_to_non_nullable
as List<ExchangeItemConfirmation>,shopDiscount: null == shopDiscount ? _self.shopDiscount : shopDiscount // ignore: cast_nullable_to_non_nullable
as double,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as double,deficit: null == deficit ? _self.deficit : deficit // ignore: cast_nullable_to_non_nullable
as double,underpaid: null == underpaid ? _self.underpaid : underpaid // ignore: cast_nullable_to_non_nullable
as double,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}
/// Create a copy of Return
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


/// Adds pattern-matching-related methods to [Return].
extension ReturnPatterns on Return {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Return value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Return() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Return value)  $default,){
final _that = this;
switch (_that) {
case _Return():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Return value)?  $default,){
final _that = this;
switch (_that) {
case _Return() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "id")  String id, @JsonKey(name: 'date')  DateTime date, @JsonKey(name: 'total_returned_value')  double totalReturnedValue, @JsonKey(name: 'total_exchange_value')  double totalExchangeValue, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'return_line_items')  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: 'exchange_items')  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: 'typed_discount')  double shopDiscount, @JsonKey(name: "invoice_number")  String invoiceNumber, @JsonKey(name: 'change')  double change, @JsonKey(name: 'deficit')  double deficit, @JsonKey(name: 'underpaid')  double underpaid, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'transaction_id')  String transactionId, @JsonKey(name: 'member')  Member? member)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Return() when $default != null:
return $default(_that.id,_that.date,_that.totalReturnedValue,_that.totalExchangeValue,_that.amountPaid,_that.returnLineItems,_that.exchangeItems,_that.shopDiscount,_that.invoiceNumber,_that.change,_that.deficit,_that.underpaid,_that.rounding,_that.paymentMethod,_that.transactionId,_that.member);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "id")  String id, @JsonKey(name: 'date')  DateTime date, @JsonKey(name: 'total_returned_value')  double totalReturnedValue, @JsonKey(name: 'total_exchange_value')  double totalExchangeValue, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'return_line_items')  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: 'exchange_items')  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: 'typed_discount')  double shopDiscount, @JsonKey(name: "invoice_number")  String invoiceNumber, @JsonKey(name: 'change')  double change, @JsonKey(name: 'deficit')  double deficit, @JsonKey(name: 'underpaid')  double underpaid, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'transaction_id')  String transactionId, @JsonKey(name: 'member')  Member? member)  $default,) {final _that = this;
switch (_that) {
case _Return():
return $default(_that.id,_that.date,_that.totalReturnedValue,_that.totalExchangeValue,_that.amountPaid,_that.returnLineItems,_that.exchangeItems,_that.shopDiscount,_that.invoiceNumber,_that.change,_that.deficit,_that.underpaid,_that.rounding,_that.paymentMethod,_that.transactionId,_that.member);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "id")  String id, @JsonKey(name: 'date')  DateTime date, @JsonKey(name: 'total_returned_value')  double totalReturnedValue, @JsonKey(name: 'total_exchange_value')  double totalExchangeValue, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'return_line_items')  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: 'exchange_items')  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: 'typed_discount')  double shopDiscount, @JsonKey(name: "invoice_number")  String invoiceNumber, @JsonKey(name: 'change')  double change, @JsonKey(name: 'deficit')  double deficit, @JsonKey(name: 'underpaid')  double underpaid, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'transaction_id')  String transactionId, @JsonKey(name: 'member')  Member? member)?  $default,) {final _that = this;
switch (_that) {
case _Return() when $default != null:
return $default(_that.id,_that.date,_that.totalReturnedValue,_that.totalExchangeValue,_that.amountPaid,_that.returnLineItems,_that.exchangeItems,_that.shopDiscount,_that.invoiceNumber,_that.change,_that.deficit,_that.underpaid,_that.rounding,_that.paymentMethod,_that.transactionId,_that.member);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _Return implements Return {
  const _Return({@JsonKey(name: "id") required this.id, @JsonKey(name: 'date') required this.date, @JsonKey(name: 'total_returned_value') required this.totalReturnedValue, @JsonKey(name: 'total_exchange_value') required this.totalExchangeValue, @JsonKey(name: 'amount_paid') required this.amountPaid, @JsonKey(name: 'return_line_items') required final  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: 'exchange_items') required final  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: 'typed_discount') required this.shopDiscount, @JsonKey(name: "invoice_number") required this.invoiceNumber, @JsonKey(name: 'change') required this.change, @JsonKey(name: 'deficit') required this.deficit, @JsonKey(name: 'underpaid') required this.underpaid, @JsonKey(name: 'rounding') required this.rounding, @JsonKey(name: 'payment_method') required this.paymentMethod, @JsonKey(name: 'transaction_id') required this.transactionId, @JsonKey(name: 'member') this.member}): _returnLineItems = returnLineItems,_exchangeItems = exchangeItems;
  factory _Return.fromJson(Map<String, dynamic> json) => _$ReturnFromJson(json);

@override@JsonKey(name: "id") final  String id;
@override@JsonKey(name: 'date') final  DateTime date;
@override@JsonKey(name: 'total_returned_value') final  double totalReturnedValue;
@override@JsonKey(name: 'total_exchange_value') final  double totalExchangeValue;
@override@JsonKey(name: 'amount_paid') final  double amountPaid;
 final  List<ReturnLineItemConfirmation> _returnLineItems;
@override@JsonKey(name: 'return_line_items') List<ReturnLineItemConfirmation> get returnLineItems {
  if (_returnLineItems is EqualUnmodifiableListView) return _returnLineItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_returnLineItems);
}

 final  List<ExchangeItemConfirmation> _exchangeItems;
@override@JsonKey(name: 'exchange_items') List<ExchangeItemConfirmation> get exchangeItems {
  if (_exchangeItems is EqualUnmodifiableListView) return _exchangeItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exchangeItems);
}

@override@JsonKey(name: 'typed_discount') final  double shopDiscount;
@override@JsonKey(name: "invoice_number") final  String invoiceNumber;
@override@JsonKey(name: 'change') final  double change;
@override@JsonKey(name: 'deficit') final  double deficit;
@override@JsonKey(name: 'underpaid') final  double underpaid;
@override@JsonKey(name: 'rounding') final  double rounding;
@override@JsonKey(name: 'payment_method') final  PaymentMethod paymentMethod;
@override@JsonKey(name: 'transaction_id') final  String transactionId;
@override@JsonKey(name: 'member') final  Member? member;

/// Create a copy of Return
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnCopyWith<_Return> get copyWith => __$ReturnCopyWithImpl<_Return>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Return&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue)&&(identical(other.totalExchangeValue, totalExchangeValue) || other.totalExchangeValue == totalExchangeValue)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&const DeepCollectionEquality().equals(other._returnLineItems, _returnLineItems)&&const DeepCollectionEquality().equals(other._exchangeItems, _exchangeItems)&&(identical(other.shopDiscount, shopDiscount) || other.shopDiscount == shopDiscount)&&(identical(other.invoiceNumber, invoiceNumber) || other.invoiceNumber == invoiceNumber)&&(identical(other.change, change) || other.change == change)&&(identical(other.deficit, deficit) || other.deficit == deficit)&&(identical(other.underpaid, underpaid) || other.underpaid == underpaid)&&(identical(other.rounding, rounding) || other.rounding == rounding)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,date,totalReturnedValue,totalExchangeValue,amountPaid,const DeepCollectionEquality().hash(_returnLineItems),const DeepCollectionEquality().hash(_exchangeItems),shopDiscount,invoiceNumber,change,deficit,underpaid,rounding,paymentMethod,transactionId,member);

@override
String toString() {
  return 'Return(id: $id, date: $date, totalReturnedValue: $totalReturnedValue, totalExchangeValue: $totalExchangeValue, amountPaid: $amountPaid, returnLineItems: $returnLineItems, exchangeItems: $exchangeItems, shopDiscount: $shopDiscount, invoiceNumber: $invoiceNumber, change: $change, deficit: $deficit, underpaid: $underpaid, rounding: $rounding, paymentMethod: $paymentMethod, transactionId: $transactionId, member: $member)';
}


}

/// @nodoc
abstract mixin class _$ReturnCopyWith<$Res> implements $ReturnCopyWith<$Res> {
  factory _$ReturnCopyWith(_Return value, $Res Function(_Return) _then) = __$ReturnCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "id") String id,@JsonKey(name: 'date') DateTime date,@JsonKey(name: 'total_returned_value') double totalReturnedValue,@JsonKey(name: 'total_exchange_value') double totalExchangeValue,@JsonKey(name: 'amount_paid') double amountPaid,@JsonKey(name: 'return_line_items') List<ReturnLineItemConfirmation> returnLineItems,@JsonKey(name: 'exchange_items') List<ExchangeItemConfirmation> exchangeItems,@JsonKey(name: 'typed_discount') double shopDiscount,@JsonKey(name: "invoice_number") String invoiceNumber,@JsonKey(name: 'change') double change,@JsonKey(name: 'deficit') double deficit,@JsonKey(name: 'underpaid') double underpaid,@JsonKey(name: 'rounding') double rounding,@JsonKey(name: 'payment_method') PaymentMethod paymentMethod,@JsonKey(name: 'transaction_id') String transactionId,@JsonKey(name: 'member') Member? member
});


@override $MemberCopyWith<$Res>? get member;

}
/// @nodoc
class __$ReturnCopyWithImpl<$Res>
    implements _$ReturnCopyWith<$Res> {
  __$ReturnCopyWithImpl(this._self, this._then);

  final _Return _self;
  final $Res Function(_Return) _then;

/// Create a copy of Return
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? totalReturnedValue = null,Object? totalExchangeValue = null,Object? amountPaid = null,Object? returnLineItems = null,Object? exchangeItems = null,Object? shopDiscount = null,Object? invoiceNumber = null,Object? change = null,Object? deficit = null,Object? underpaid = null,Object? rounding = null,Object? paymentMethod = null,Object? transactionId = null,Object? member = freezed,}) {
  return _then(_Return(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as double,totalExchangeValue: null == totalExchangeValue ? _self.totalExchangeValue : totalExchangeValue // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,returnLineItems: null == returnLineItems ? _self._returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItemConfirmation>,exchangeItems: null == exchangeItems ? _self._exchangeItems : exchangeItems // ignore: cast_nullable_to_non_nullable
as List<ExchangeItemConfirmation>,shopDiscount: null == shopDiscount ? _self.shopDiscount : shopDiscount // ignore: cast_nullable_to_non_nullable
as double,invoiceNumber: null == invoiceNumber ? _self.invoiceNumber : invoiceNumber // ignore: cast_nullable_to_non_nullable
as String,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as double,deficit: null == deficit ? _self.deficit : deficit // ignore: cast_nullable_to_non_nullable
as double,underpaid: null == underpaid ? _self.underpaid : underpaid // ignore: cast_nullable_to_non_nullable
as double,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}

/// Create a copy of Return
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
