// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductLine {

 Product get product; int get quantity;@JsonKey(name: 'price_at_purchase') double get priceAtPurchase;@JsonKey(name: 'sub_total') double get subTotal;
/// Create a copy of ProductLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductLineCopyWith<ProductLine> get copyWith => _$ProductLineCopyWithImpl<ProductLine>(this as ProductLine, _$identity);

  /// Serializes this ProductLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductLine&&(identical(other.product, product) || other.product == product)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.priceAtPurchase, priceAtPurchase) || other.priceAtPurchase == priceAtPurchase)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,product,quantity,priceAtPurchase,subTotal);

@override
String toString() {
  return 'ProductLine(product: $product, quantity: $quantity, priceAtPurchase: $priceAtPurchase, subTotal: $subTotal)';
}


}

/// @nodoc
abstract mixin class $ProductLineCopyWith<$Res>  {
  factory $ProductLineCopyWith(ProductLine value, $Res Function(ProductLine) _then) = _$ProductLineCopyWithImpl;
@useResult
$Res call({
 Product product, int quantity,@JsonKey(name: 'price_at_purchase') double priceAtPurchase,@JsonKey(name: 'sub_total') double subTotal
});


$ProductCopyWith<$Res> get product;

}
/// @nodoc
class _$ProductLineCopyWithImpl<$Res>
    implements $ProductLineCopyWith<$Res> {
  _$ProductLineCopyWithImpl(this._self, this._then);

  final ProductLine _self;
  final $Res Function(ProductLine) _then;

/// Create a copy of ProductLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? quantity = null,Object? priceAtPurchase = null,Object? subTotal = null,}) {
  return _then(_self.copyWith(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,priceAtPurchase: null == priceAtPurchase ? _self.priceAtPurchase : priceAtPurchase // ignore: cast_nullable_to_non_nullable
as double,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of ProductLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductLine].
extension ProductLinePatterns on ProductLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductLine value)  $default,){
final _that = this;
switch (_that) {
case _ProductLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductLine value)?  $default,){
final _that = this;
switch (_that) {
case _ProductLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Product product,  int quantity, @JsonKey(name: 'price_at_purchase')  double priceAtPurchase, @JsonKey(name: 'sub_total')  double subTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductLine() when $default != null:
return $default(_that.product,_that.quantity,_that.priceAtPurchase,_that.subTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Product product,  int quantity, @JsonKey(name: 'price_at_purchase')  double priceAtPurchase, @JsonKey(name: 'sub_total')  double subTotal)  $default,) {final _that = this;
switch (_that) {
case _ProductLine():
return $default(_that.product,_that.quantity,_that.priceAtPurchase,_that.subTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Product product,  int quantity, @JsonKey(name: 'price_at_purchase')  double priceAtPurchase, @JsonKey(name: 'sub_total')  double subTotal)?  $default,) {final _that = this;
switch (_that) {
case _ProductLine() when $default != null:
return $default(_that.product,_that.quantity,_that.priceAtPurchase,_that.subTotal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductLine extends ProductLine {
   _ProductLine({required this.product, required this.quantity, @JsonKey(name: 'price_at_purchase') required this.priceAtPurchase, @JsonKey(name: 'sub_total') required this.subTotal}): super._();
  factory _ProductLine.fromJson(Map<String, dynamic> json) => _$ProductLineFromJson(json);

@override final  Product product;
@override final  int quantity;
@override@JsonKey(name: 'price_at_purchase') final  double priceAtPurchase;
@override@JsonKey(name: 'sub_total') final  double subTotal;

/// Create a copy of ProductLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductLineCopyWith<_ProductLine> get copyWith => __$ProductLineCopyWithImpl<_ProductLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductLineToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductLine&&(identical(other.product, product) || other.product == product)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.priceAtPurchase, priceAtPurchase) || other.priceAtPurchase == priceAtPurchase)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,product,quantity,priceAtPurchase,subTotal);

@override
String toString() {
  return 'ProductLine(product: $product, quantity: $quantity, priceAtPurchase: $priceAtPurchase, subTotal: $subTotal)';
}


}

/// @nodoc
abstract mixin class _$ProductLineCopyWith<$Res> implements $ProductLineCopyWith<$Res> {
  factory _$ProductLineCopyWith(_ProductLine value, $Res Function(_ProductLine) _then) = __$ProductLineCopyWithImpl;
@override @useResult
$Res call({
 Product product, int quantity,@JsonKey(name: 'price_at_purchase') double priceAtPurchase,@JsonKey(name: 'sub_total') double subTotal
});


@override $ProductCopyWith<$Res> get product;

}
/// @nodoc
class __$ProductLineCopyWithImpl<$Res>
    implements _$ProductLineCopyWith<$Res> {
  __$ProductLineCopyWithImpl(this._self, this._then);

  final _ProductLine _self;
  final $Res Function(_ProductLine) _then;

/// Create a copy of ProductLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? quantity = null,Object? priceAtPurchase = null,Object? subTotal = null,}) {
  return _then(_ProductLine(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,priceAtPurchase: null == priceAtPurchase ? _self.priceAtPurchase : priceAtPurchase // ignore: cast_nullable_to_non_nullable
as double,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of ProductLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

// dart format on
