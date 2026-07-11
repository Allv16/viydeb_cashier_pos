// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_confirmation_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnConfirmationRequest {

@JsonKey(name: "transaction_id") String get transactionId;@JsonKey(name: 'returned_line_items') List<ReturnLineItem> get returnLineItems;@JsonKey(name: 'exchange_items') List<ProductLineRequest> get exchangeItems;@JsonKey(name: 'typed_discount') double get shopDiscount;@JsonKey(name: 'store_id') String get storeId;
/// Create a copy of ReturnConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnConfirmationRequestCopyWith<ReturnConfirmationRequest> get copyWith => _$ReturnConfirmationRequestCopyWithImpl<ReturnConfirmationRequest>(this as ReturnConfirmationRequest, _$identity);

  /// Serializes this ReturnConfirmationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnConfirmationRequest&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&const DeepCollectionEquality().equals(other.returnLineItems, returnLineItems)&&const DeepCollectionEquality().equals(other.exchangeItems, exchangeItems)&&(identical(other.shopDiscount, shopDiscount) || other.shopDiscount == shopDiscount)&&(identical(other.storeId, storeId) || other.storeId == storeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionId,const DeepCollectionEquality().hash(returnLineItems),const DeepCollectionEquality().hash(exchangeItems),shopDiscount,storeId);

@override
String toString() {
  return 'ReturnConfirmationRequest(transactionId: $transactionId, returnLineItems: $returnLineItems, exchangeItems: $exchangeItems, shopDiscount: $shopDiscount, storeId: $storeId)';
}


}

/// @nodoc
abstract mixin class $ReturnConfirmationRequestCopyWith<$Res>  {
  factory $ReturnConfirmationRequestCopyWith(ReturnConfirmationRequest value, $Res Function(ReturnConfirmationRequest) _then) = _$ReturnConfirmationRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "transaction_id") String transactionId,@JsonKey(name: 'returned_line_items') List<ReturnLineItem> returnLineItems,@JsonKey(name: 'exchange_items') List<ProductLineRequest> exchangeItems,@JsonKey(name: 'typed_discount') double shopDiscount,@JsonKey(name: 'store_id') String storeId
});




}
/// @nodoc
class _$ReturnConfirmationRequestCopyWithImpl<$Res>
    implements $ReturnConfirmationRequestCopyWith<$Res> {
  _$ReturnConfirmationRequestCopyWithImpl(this._self, this._then);

  final ReturnConfirmationRequest _self;
  final $Res Function(ReturnConfirmationRequest) _then;

/// Create a copy of ReturnConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionId = null,Object? returnLineItems = null,Object? exchangeItems = null,Object? shopDiscount = null,Object? storeId = null,}) {
  return _then(_self.copyWith(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,returnLineItems: null == returnLineItems ? _self.returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItem>,exchangeItems: null == exchangeItems ? _self.exchangeItems : exchangeItems // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,shopDiscount: null == shopDiscount ? _self.shopDiscount : shopDiscount // ignore: cast_nullable_to_non_nullable
as double,storeId: null == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnConfirmationRequest].
extension ReturnConfirmationRequestPatterns on ReturnConfirmationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnConfirmationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnConfirmationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnConfirmationRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReturnConfirmationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnConfirmationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnConfirmationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "transaction_id")  String transactionId, @JsonKey(name: 'returned_line_items')  List<ReturnLineItem> returnLineItems, @JsonKey(name: 'exchange_items')  List<ProductLineRequest> exchangeItems, @JsonKey(name: 'typed_discount')  double shopDiscount, @JsonKey(name: 'store_id')  String storeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnConfirmationRequest() when $default != null:
return $default(_that.transactionId,_that.returnLineItems,_that.exchangeItems,_that.shopDiscount,_that.storeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "transaction_id")  String transactionId, @JsonKey(name: 'returned_line_items')  List<ReturnLineItem> returnLineItems, @JsonKey(name: 'exchange_items')  List<ProductLineRequest> exchangeItems, @JsonKey(name: 'typed_discount')  double shopDiscount, @JsonKey(name: 'store_id')  String storeId)  $default,) {final _that = this;
switch (_that) {
case _ReturnConfirmationRequest():
return $default(_that.transactionId,_that.returnLineItems,_that.exchangeItems,_that.shopDiscount,_that.storeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "transaction_id")  String transactionId, @JsonKey(name: 'returned_line_items')  List<ReturnLineItem> returnLineItems, @JsonKey(name: 'exchange_items')  List<ProductLineRequest> exchangeItems, @JsonKey(name: 'typed_discount')  double shopDiscount, @JsonKey(name: 'store_id')  String storeId)?  $default,) {final _that = this;
switch (_that) {
case _ReturnConfirmationRequest() when $default != null:
return $default(_that.transactionId,_that.returnLineItems,_that.exchangeItems,_that.shopDiscount,_that.storeId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ReturnConfirmationRequest implements ReturnConfirmationRequest {
   _ReturnConfirmationRequest({@JsonKey(name: "transaction_id") required this.transactionId, @JsonKey(name: 'returned_line_items') required final  List<ReturnLineItem> returnLineItems, @JsonKey(name: 'exchange_items') required final  List<ProductLineRequest> exchangeItems, @JsonKey(name: 'typed_discount') required this.shopDiscount, @JsonKey(name: 'store_id') required this.storeId}): _returnLineItems = returnLineItems,_exchangeItems = exchangeItems;
  factory _ReturnConfirmationRequest.fromJson(Map<String, dynamic> json) => _$ReturnConfirmationRequestFromJson(json);

@override@JsonKey(name: "transaction_id") final  String transactionId;
 final  List<ReturnLineItem> _returnLineItems;
@override@JsonKey(name: 'returned_line_items') List<ReturnLineItem> get returnLineItems {
  if (_returnLineItems is EqualUnmodifiableListView) return _returnLineItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_returnLineItems);
}

 final  List<ProductLineRequest> _exchangeItems;
@override@JsonKey(name: 'exchange_items') List<ProductLineRequest> get exchangeItems {
  if (_exchangeItems is EqualUnmodifiableListView) return _exchangeItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exchangeItems);
}

@override@JsonKey(name: 'typed_discount') final  double shopDiscount;
@override@JsonKey(name: 'store_id') final  String storeId;

/// Create a copy of ReturnConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnConfirmationRequestCopyWith<_ReturnConfirmationRequest> get copyWith => __$ReturnConfirmationRequestCopyWithImpl<_ReturnConfirmationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnConfirmationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnConfirmationRequest&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&const DeepCollectionEquality().equals(other._returnLineItems, _returnLineItems)&&const DeepCollectionEquality().equals(other._exchangeItems, _exchangeItems)&&(identical(other.shopDiscount, shopDiscount) || other.shopDiscount == shopDiscount)&&(identical(other.storeId, storeId) || other.storeId == storeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionId,const DeepCollectionEquality().hash(_returnLineItems),const DeepCollectionEquality().hash(_exchangeItems),shopDiscount,storeId);

@override
String toString() {
  return 'ReturnConfirmationRequest(transactionId: $transactionId, returnLineItems: $returnLineItems, exchangeItems: $exchangeItems, shopDiscount: $shopDiscount, storeId: $storeId)';
}


}

/// @nodoc
abstract mixin class _$ReturnConfirmationRequestCopyWith<$Res> implements $ReturnConfirmationRequestCopyWith<$Res> {
  factory _$ReturnConfirmationRequestCopyWith(_ReturnConfirmationRequest value, $Res Function(_ReturnConfirmationRequest) _then) = __$ReturnConfirmationRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "transaction_id") String transactionId,@JsonKey(name: 'returned_line_items') List<ReturnLineItem> returnLineItems,@JsonKey(name: 'exchange_items') List<ProductLineRequest> exchangeItems,@JsonKey(name: 'typed_discount') double shopDiscount,@JsonKey(name: 'store_id') String storeId
});




}
/// @nodoc
class __$ReturnConfirmationRequestCopyWithImpl<$Res>
    implements _$ReturnConfirmationRequestCopyWith<$Res> {
  __$ReturnConfirmationRequestCopyWithImpl(this._self, this._then);

  final _ReturnConfirmationRequest _self;
  final $Res Function(_ReturnConfirmationRequest) _then;

/// Create a copy of ReturnConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionId = null,Object? returnLineItems = null,Object? exchangeItems = null,Object? shopDiscount = null,Object? storeId = null,}) {
  return _then(_ReturnConfirmationRequest(
transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as String,returnLineItems: null == returnLineItems ? _self._returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItem>,exchangeItems: null == exchangeItems ? _self._exchangeItems : exchangeItems // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,shopDiscount: null == shopDiscount ? _self.shopDiscount : shopDiscount // ignore: cast_nullable_to_non_nullable
as double,storeId: null == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
