// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_confirmation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnConfirmation {

@JsonKey(name: "return_line_items") List<ReturnLineItemConfirmation> get returnLineItems;@JsonKey(name: "exchange_items") List<ExchangeItemConfirmation> get exchangeItems;@JsonKey(name: "total_return_value") double get totalReturnedValue;@JsonKey(name: "total_exchange_value") double get totalExchangeValue;@JsonKey(name: "discount") double get shopDiscount;@JsonKey(name: "deficit") double get deficit;@JsonKey(name: "underpaid") double get underpaid;@JsonKey(name: "rounding") double get rounding;
/// Create a copy of ReturnConfirmation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnConfirmationCopyWith<ReturnConfirmation> get copyWith => _$ReturnConfirmationCopyWithImpl<ReturnConfirmation>(this as ReturnConfirmation, _$identity);

  /// Serializes this ReturnConfirmation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnConfirmation&&const DeepCollectionEquality().equals(other.returnLineItems, returnLineItems)&&const DeepCollectionEquality().equals(other.exchangeItems, exchangeItems)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue)&&(identical(other.totalExchangeValue, totalExchangeValue) || other.totalExchangeValue == totalExchangeValue)&&(identical(other.shopDiscount, shopDiscount) || other.shopDiscount == shopDiscount)&&(identical(other.deficit, deficit) || other.deficit == deficit)&&(identical(other.underpaid, underpaid) || other.underpaid == underpaid)&&(identical(other.rounding, rounding) || other.rounding == rounding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(returnLineItems),const DeepCollectionEquality().hash(exchangeItems),totalReturnedValue,totalExchangeValue,shopDiscount,deficit,underpaid,rounding);

@override
String toString() {
  return 'ReturnConfirmation(returnLineItems: $returnLineItems, exchangeItems: $exchangeItems, totalReturnedValue: $totalReturnedValue, totalExchangeValue: $totalExchangeValue, shopDiscount: $shopDiscount, deficit: $deficit, underpaid: $underpaid, rounding: $rounding)';
}


}

/// @nodoc
abstract mixin class $ReturnConfirmationCopyWith<$Res>  {
  factory $ReturnConfirmationCopyWith(ReturnConfirmation value, $Res Function(ReturnConfirmation) _then) = _$ReturnConfirmationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "return_line_items") List<ReturnLineItemConfirmation> returnLineItems,@JsonKey(name: "exchange_items") List<ExchangeItemConfirmation> exchangeItems,@JsonKey(name: "total_return_value") double totalReturnedValue,@JsonKey(name: "total_exchange_value") double totalExchangeValue,@JsonKey(name: "discount") double shopDiscount,@JsonKey(name: "deficit") double deficit,@JsonKey(name: "underpaid") double underpaid,@JsonKey(name: "rounding") double rounding
});




}
/// @nodoc
class _$ReturnConfirmationCopyWithImpl<$Res>
    implements $ReturnConfirmationCopyWith<$Res> {
  _$ReturnConfirmationCopyWithImpl(this._self, this._then);

  final ReturnConfirmation _self;
  final $Res Function(ReturnConfirmation) _then;

/// Create a copy of ReturnConfirmation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? returnLineItems = null,Object? exchangeItems = null,Object? totalReturnedValue = null,Object? totalExchangeValue = null,Object? shopDiscount = null,Object? deficit = null,Object? underpaid = null,Object? rounding = null,}) {
  return _then(_self.copyWith(
returnLineItems: null == returnLineItems ? _self.returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItemConfirmation>,exchangeItems: null == exchangeItems ? _self.exchangeItems : exchangeItems // ignore: cast_nullable_to_non_nullable
as List<ExchangeItemConfirmation>,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as double,totalExchangeValue: null == totalExchangeValue ? _self.totalExchangeValue : totalExchangeValue // ignore: cast_nullable_to_non_nullable
as double,shopDiscount: null == shopDiscount ? _self.shopDiscount : shopDiscount // ignore: cast_nullable_to_non_nullable
as double,deficit: null == deficit ? _self.deficit : deficit // ignore: cast_nullable_to_non_nullable
as double,underpaid: null == underpaid ? _self.underpaid : underpaid // ignore: cast_nullable_to_non_nullable
as double,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnConfirmation].
extension ReturnConfirmationPatterns on ReturnConfirmation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnConfirmation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnConfirmation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnConfirmation value)  $default,){
final _that = this;
switch (_that) {
case _ReturnConfirmation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnConfirmation value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnConfirmation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "return_line_items")  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: "exchange_items")  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: "total_return_value")  double totalReturnedValue, @JsonKey(name: "total_exchange_value")  double totalExchangeValue, @JsonKey(name: "discount")  double shopDiscount, @JsonKey(name: "deficit")  double deficit, @JsonKey(name: "underpaid")  double underpaid, @JsonKey(name: "rounding")  double rounding)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnConfirmation() when $default != null:
return $default(_that.returnLineItems,_that.exchangeItems,_that.totalReturnedValue,_that.totalExchangeValue,_that.shopDiscount,_that.deficit,_that.underpaid,_that.rounding);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "return_line_items")  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: "exchange_items")  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: "total_return_value")  double totalReturnedValue, @JsonKey(name: "total_exchange_value")  double totalExchangeValue, @JsonKey(name: "discount")  double shopDiscount, @JsonKey(name: "deficit")  double deficit, @JsonKey(name: "underpaid")  double underpaid, @JsonKey(name: "rounding")  double rounding)  $default,) {final _that = this;
switch (_that) {
case _ReturnConfirmation():
return $default(_that.returnLineItems,_that.exchangeItems,_that.totalReturnedValue,_that.totalExchangeValue,_that.shopDiscount,_that.deficit,_that.underpaid,_that.rounding);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "return_line_items")  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: "exchange_items")  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: "total_return_value")  double totalReturnedValue, @JsonKey(name: "total_exchange_value")  double totalExchangeValue, @JsonKey(name: "discount")  double shopDiscount, @JsonKey(name: "deficit")  double deficit, @JsonKey(name: "underpaid")  double underpaid, @JsonKey(name: "rounding")  double rounding)?  $default,) {final _that = this;
switch (_that) {
case _ReturnConfirmation() when $default != null:
return $default(_that.returnLineItems,_that.exchangeItems,_that.totalReturnedValue,_that.totalExchangeValue,_that.shopDiscount,_that.deficit,_that.underpaid,_that.rounding);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnConfirmation extends ReturnConfirmation {
  const _ReturnConfirmation({@JsonKey(name: "return_line_items") required final  List<ReturnLineItemConfirmation> returnLineItems, @JsonKey(name: "exchange_items") required final  List<ExchangeItemConfirmation> exchangeItems, @JsonKey(name: "total_return_value") required this.totalReturnedValue, @JsonKey(name: "total_exchange_value") required this.totalExchangeValue, @JsonKey(name: "discount") required this.shopDiscount, @JsonKey(name: "deficit") required this.deficit, @JsonKey(name: "underpaid") required this.underpaid, @JsonKey(name: "rounding") required this.rounding}): _returnLineItems = returnLineItems,_exchangeItems = exchangeItems,super._();
  factory _ReturnConfirmation.fromJson(Map<String, dynamic> json) => _$ReturnConfirmationFromJson(json);

 final  List<ReturnLineItemConfirmation> _returnLineItems;
@override@JsonKey(name: "return_line_items") List<ReturnLineItemConfirmation> get returnLineItems {
  if (_returnLineItems is EqualUnmodifiableListView) return _returnLineItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_returnLineItems);
}

 final  List<ExchangeItemConfirmation> _exchangeItems;
@override@JsonKey(name: "exchange_items") List<ExchangeItemConfirmation> get exchangeItems {
  if (_exchangeItems is EqualUnmodifiableListView) return _exchangeItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exchangeItems);
}

@override@JsonKey(name: "total_return_value") final  double totalReturnedValue;
@override@JsonKey(name: "total_exchange_value") final  double totalExchangeValue;
@override@JsonKey(name: "discount") final  double shopDiscount;
@override@JsonKey(name: "deficit") final  double deficit;
@override@JsonKey(name: "underpaid") final  double underpaid;
@override@JsonKey(name: "rounding") final  double rounding;

/// Create a copy of ReturnConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnConfirmationCopyWith<_ReturnConfirmation> get copyWith => __$ReturnConfirmationCopyWithImpl<_ReturnConfirmation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnConfirmationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnConfirmation&&const DeepCollectionEquality().equals(other._returnLineItems, _returnLineItems)&&const DeepCollectionEquality().equals(other._exchangeItems, _exchangeItems)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue)&&(identical(other.totalExchangeValue, totalExchangeValue) || other.totalExchangeValue == totalExchangeValue)&&(identical(other.shopDiscount, shopDiscount) || other.shopDiscount == shopDiscount)&&(identical(other.deficit, deficit) || other.deficit == deficit)&&(identical(other.underpaid, underpaid) || other.underpaid == underpaid)&&(identical(other.rounding, rounding) || other.rounding == rounding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_returnLineItems),const DeepCollectionEquality().hash(_exchangeItems),totalReturnedValue,totalExchangeValue,shopDiscount,deficit,underpaid,rounding);

@override
String toString() {
  return 'ReturnConfirmation(returnLineItems: $returnLineItems, exchangeItems: $exchangeItems, totalReturnedValue: $totalReturnedValue, totalExchangeValue: $totalExchangeValue, shopDiscount: $shopDiscount, deficit: $deficit, underpaid: $underpaid, rounding: $rounding)';
}


}

/// @nodoc
abstract mixin class _$ReturnConfirmationCopyWith<$Res> implements $ReturnConfirmationCopyWith<$Res> {
  factory _$ReturnConfirmationCopyWith(_ReturnConfirmation value, $Res Function(_ReturnConfirmation) _then) = __$ReturnConfirmationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "return_line_items") List<ReturnLineItemConfirmation> returnLineItems,@JsonKey(name: "exchange_items") List<ExchangeItemConfirmation> exchangeItems,@JsonKey(name: "total_return_value") double totalReturnedValue,@JsonKey(name: "total_exchange_value") double totalExchangeValue,@JsonKey(name: "discount") double shopDiscount,@JsonKey(name: "deficit") double deficit,@JsonKey(name: "underpaid") double underpaid,@JsonKey(name: "rounding") double rounding
});




}
/// @nodoc
class __$ReturnConfirmationCopyWithImpl<$Res>
    implements _$ReturnConfirmationCopyWith<$Res> {
  __$ReturnConfirmationCopyWithImpl(this._self, this._then);

  final _ReturnConfirmation _self;
  final $Res Function(_ReturnConfirmation) _then;

/// Create a copy of ReturnConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? returnLineItems = null,Object? exchangeItems = null,Object? totalReturnedValue = null,Object? totalExchangeValue = null,Object? shopDiscount = null,Object? deficit = null,Object? underpaid = null,Object? rounding = null,}) {
  return _then(_ReturnConfirmation(
returnLineItems: null == returnLineItems ? _self._returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItemConfirmation>,exchangeItems: null == exchangeItems ? _self._exchangeItems : exchangeItems // ignore: cast_nullable_to_non_nullable
as List<ExchangeItemConfirmation>,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as double,totalExchangeValue: null == totalExchangeValue ? _self.totalExchangeValue : totalExchangeValue // ignore: cast_nullable_to_non_nullable
as double,shopDiscount: null == shopDiscount ? _self.shopDiscount : shopDiscount // ignore: cast_nullable_to_non_nullable
as double,deficit: null == deficit ? _self.deficit : deficit // ignore: cast_nullable_to_non_nullable
as double,underpaid: null == underpaid ? _self.underpaid : underpaid // ignore: cast_nullable_to_non_nullable
as double,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
