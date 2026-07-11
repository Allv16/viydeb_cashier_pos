// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_line_item_confirmation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnLineItemConfirmation {

@JsonKey(name: "product_sku") String get productSku;@JsonKey(name: "product_name") String get productName;@JsonKey(name: "returned_quantity") int get returnedQuantity;@JsonKey(name: "price_at_purchase") double get priceAtPurchase;@JsonKey(name: "size") String? get size;@JsonKey(name: "sub_total") double get subTotal;
/// Create a copy of ReturnLineItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnLineItemConfirmationCopyWith<ReturnLineItemConfirmation> get copyWith => _$ReturnLineItemConfirmationCopyWithImpl<ReturnLineItemConfirmation>(this as ReturnLineItemConfirmation, _$identity);

  /// Serializes this ReturnLineItemConfirmation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnLineItemConfirmation&&(identical(other.productSku, productSku) || other.productSku == productSku)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.returnedQuantity, returnedQuantity) || other.returnedQuantity == returnedQuantity)&&(identical(other.priceAtPurchase, priceAtPurchase) || other.priceAtPurchase == priceAtPurchase)&&(identical(other.size, size) || other.size == size)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productSku,productName,returnedQuantity,priceAtPurchase,size,subTotal);

@override
String toString() {
  return 'ReturnLineItemConfirmation(productSku: $productSku, productName: $productName, returnedQuantity: $returnedQuantity, priceAtPurchase: $priceAtPurchase, size: $size, subTotal: $subTotal)';
}


}

/// @nodoc
abstract mixin class $ReturnLineItemConfirmationCopyWith<$Res>  {
  factory $ReturnLineItemConfirmationCopyWith(ReturnLineItemConfirmation value, $Res Function(ReturnLineItemConfirmation) _then) = _$ReturnLineItemConfirmationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "product_sku") String productSku,@JsonKey(name: "product_name") String productName,@JsonKey(name: "returned_quantity") int returnedQuantity,@JsonKey(name: "price_at_purchase") double priceAtPurchase,@JsonKey(name: "size") String? size,@JsonKey(name: "sub_total") double subTotal
});




}
/// @nodoc
class _$ReturnLineItemConfirmationCopyWithImpl<$Res>
    implements $ReturnLineItemConfirmationCopyWith<$Res> {
  _$ReturnLineItemConfirmationCopyWithImpl(this._self, this._then);

  final ReturnLineItemConfirmation _self;
  final $Res Function(ReturnLineItemConfirmation) _then;

/// Create a copy of ReturnLineItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productSku = null,Object? productName = null,Object? returnedQuantity = null,Object? priceAtPurchase = null,Object? size = freezed,Object? subTotal = null,}) {
  return _then(_self.copyWith(
productSku: null == productSku ? _self.productSku : productSku // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,returnedQuantity: null == returnedQuantity ? _self.returnedQuantity : returnedQuantity // ignore: cast_nullable_to_non_nullable
as int,priceAtPurchase: null == priceAtPurchase ? _self.priceAtPurchase : priceAtPurchase // ignore: cast_nullable_to_non_nullable
as double,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnLineItemConfirmation].
extension ReturnLineItemConfirmationPatterns on ReturnLineItemConfirmation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnLineItemConfirmation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnLineItemConfirmation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnLineItemConfirmation value)  $default,){
final _that = this;
switch (_that) {
case _ReturnLineItemConfirmation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnLineItemConfirmation value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnLineItemConfirmation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "product_sku")  String productSku, @JsonKey(name: "product_name")  String productName, @JsonKey(name: "returned_quantity")  int returnedQuantity, @JsonKey(name: "price_at_purchase")  double priceAtPurchase, @JsonKey(name: "size")  String? size, @JsonKey(name: "sub_total")  double subTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnLineItemConfirmation() when $default != null:
return $default(_that.productSku,_that.productName,_that.returnedQuantity,_that.priceAtPurchase,_that.size,_that.subTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "product_sku")  String productSku, @JsonKey(name: "product_name")  String productName, @JsonKey(name: "returned_quantity")  int returnedQuantity, @JsonKey(name: "price_at_purchase")  double priceAtPurchase, @JsonKey(name: "size")  String? size, @JsonKey(name: "sub_total")  double subTotal)  $default,) {final _that = this;
switch (_that) {
case _ReturnLineItemConfirmation():
return $default(_that.productSku,_that.productName,_that.returnedQuantity,_that.priceAtPurchase,_that.size,_that.subTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "product_sku")  String productSku, @JsonKey(name: "product_name")  String productName, @JsonKey(name: "returned_quantity")  int returnedQuantity, @JsonKey(name: "price_at_purchase")  double priceAtPurchase, @JsonKey(name: "size")  String? size, @JsonKey(name: "sub_total")  double subTotal)?  $default,) {final _that = this;
switch (_that) {
case _ReturnLineItemConfirmation() when $default != null:
return $default(_that.productSku,_that.productName,_that.returnedQuantity,_that.priceAtPurchase,_that.size,_that.subTotal);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ReturnLineItemConfirmation extends ReturnLineItemConfirmation {
   _ReturnLineItemConfirmation({@JsonKey(name: "product_sku") required this.productSku, @JsonKey(name: "product_name") required this.productName, @JsonKey(name: "returned_quantity") required this.returnedQuantity, @JsonKey(name: "price_at_purchase") required this.priceAtPurchase, @JsonKey(name: "size") this.size, @JsonKey(name: "sub_total") required this.subTotal}): super._();
  factory _ReturnLineItemConfirmation.fromJson(Map<String, dynamic> json) => _$ReturnLineItemConfirmationFromJson(json);

@override@JsonKey(name: "product_sku") final  String productSku;
@override@JsonKey(name: "product_name") final  String productName;
@override@JsonKey(name: "returned_quantity") final  int returnedQuantity;
@override@JsonKey(name: "price_at_purchase") final  double priceAtPurchase;
@override@JsonKey(name: "size") final  String? size;
@override@JsonKey(name: "sub_total") final  double subTotal;

/// Create a copy of ReturnLineItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnLineItemConfirmationCopyWith<_ReturnLineItemConfirmation> get copyWith => __$ReturnLineItemConfirmationCopyWithImpl<_ReturnLineItemConfirmation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnLineItemConfirmationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnLineItemConfirmation&&(identical(other.productSku, productSku) || other.productSku == productSku)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.returnedQuantity, returnedQuantity) || other.returnedQuantity == returnedQuantity)&&(identical(other.priceAtPurchase, priceAtPurchase) || other.priceAtPurchase == priceAtPurchase)&&(identical(other.size, size) || other.size == size)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productSku,productName,returnedQuantity,priceAtPurchase,size,subTotal);

@override
String toString() {
  return 'ReturnLineItemConfirmation(productSku: $productSku, productName: $productName, returnedQuantity: $returnedQuantity, priceAtPurchase: $priceAtPurchase, size: $size, subTotal: $subTotal)';
}


}

/// @nodoc
abstract mixin class _$ReturnLineItemConfirmationCopyWith<$Res> implements $ReturnLineItemConfirmationCopyWith<$Res> {
  factory _$ReturnLineItemConfirmationCopyWith(_ReturnLineItemConfirmation value, $Res Function(_ReturnLineItemConfirmation) _then) = __$ReturnLineItemConfirmationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "product_sku") String productSku,@JsonKey(name: "product_name") String productName,@JsonKey(name: "returned_quantity") int returnedQuantity,@JsonKey(name: "price_at_purchase") double priceAtPurchase,@JsonKey(name: "size") String? size,@JsonKey(name: "sub_total") double subTotal
});




}
/// @nodoc
class __$ReturnLineItemConfirmationCopyWithImpl<$Res>
    implements _$ReturnLineItemConfirmationCopyWith<$Res> {
  __$ReturnLineItemConfirmationCopyWithImpl(this._self, this._then);

  final _ReturnLineItemConfirmation _self;
  final $Res Function(_ReturnLineItemConfirmation) _then;

/// Create a copy of ReturnLineItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productSku = null,Object? productName = null,Object? returnedQuantity = null,Object? priceAtPurchase = null,Object? size = freezed,Object? subTotal = null,}) {
  return _then(_ReturnLineItemConfirmation(
productSku: null == productSku ? _self.productSku : productSku // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,returnedQuantity: null == returnedQuantity ? _self.returnedQuantity : returnedQuantity // ignore: cast_nullable_to_non_nullable
as int,priceAtPurchase: null == priceAtPurchase ? _self.priceAtPurchase : priceAtPurchase // ignore: cast_nullable_to_non_nullable
as double,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
