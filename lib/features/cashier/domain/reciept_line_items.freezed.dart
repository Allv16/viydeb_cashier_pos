// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reciept_line_items.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecieptLineItems {

@JsonKey(name: 'id') String get id;@JsonKey(name: 'product_sku') String get productSku; double get amount; int get quantity;@JsonKey(name: 'product_name') String get productName;@JsonKey(name: 'price_at_purchase') double get priceAtPurchase; String get size;
/// Create a copy of RecieptLineItems
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecieptLineItemsCopyWith<RecieptLineItems> get copyWith => _$RecieptLineItemsCopyWithImpl<RecieptLineItems>(this as RecieptLineItems, _$identity);

  /// Serializes this RecieptLineItems to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecieptLineItems&&(identical(other.id, id) || other.id == id)&&(identical(other.productSku, productSku) || other.productSku == productSku)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.priceAtPurchase, priceAtPurchase) || other.priceAtPurchase == priceAtPurchase)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productSku,amount,quantity,productName,priceAtPurchase,size);

@override
String toString() {
  return 'RecieptLineItems(id: $id, productSku: $productSku, amount: $amount, quantity: $quantity, productName: $productName, priceAtPurchase: $priceAtPurchase, size: $size)';
}


}

/// @nodoc
abstract mixin class $RecieptLineItemsCopyWith<$Res>  {
  factory $RecieptLineItemsCopyWith(RecieptLineItems value, $Res Function(RecieptLineItems) _then) = _$RecieptLineItemsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'product_sku') String productSku, double amount, int quantity,@JsonKey(name: 'product_name') String productName,@JsonKey(name: 'price_at_purchase') double priceAtPurchase, String size
});




}
/// @nodoc
class _$RecieptLineItemsCopyWithImpl<$Res>
    implements $RecieptLineItemsCopyWith<$Res> {
  _$RecieptLineItemsCopyWithImpl(this._self, this._then);

  final RecieptLineItems _self;
  final $Res Function(RecieptLineItems) _then;

/// Create a copy of RecieptLineItems
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productSku = null,Object? amount = null,Object? quantity = null,Object? productName = null,Object? priceAtPurchase = null,Object? size = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productSku: null == productSku ? _self.productSku : productSku // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,priceAtPurchase: null == priceAtPurchase ? _self.priceAtPurchase : priceAtPurchase // ignore: cast_nullable_to_non_nullable
as double,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecieptLineItems].
extension RecieptLineItemsPatterns on RecieptLineItems {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecieptLineItems value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecieptLineItems() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecieptLineItems value)  $default,){
final _that = this;
switch (_that) {
case _RecieptLineItems():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecieptLineItems value)?  $default,){
final _that = this;
switch (_that) {
case _RecieptLineItems() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'product_sku')  String productSku,  double amount,  int quantity, @JsonKey(name: 'product_name')  String productName, @JsonKey(name: 'price_at_purchase')  double priceAtPurchase,  String size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecieptLineItems() when $default != null:
return $default(_that.id,_that.productSku,_that.amount,_that.quantity,_that.productName,_that.priceAtPurchase,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'product_sku')  String productSku,  double amount,  int quantity, @JsonKey(name: 'product_name')  String productName, @JsonKey(name: 'price_at_purchase')  double priceAtPurchase,  String size)  $default,) {final _that = this;
switch (_that) {
case _RecieptLineItems():
return $default(_that.id,_that.productSku,_that.amount,_that.quantity,_that.productName,_that.priceAtPurchase,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String id, @JsonKey(name: 'product_sku')  String productSku,  double amount,  int quantity, @JsonKey(name: 'product_name')  String productName, @JsonKey(name: 'price_at_purchase')  double priceAtPurchase,  String size)?  $default,) {final _that = this;
switch (_that) {
case _RecieptLineItems() when $default != null:
return $default(_that.id,_that.productSku,_that.amount,_that.quantity,_that.productName,_that.priceAtPurchase,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecieptLineItems extends RecieptLineItems {
   _RecieptLineItems({@JsonKey(name: 'id') required this.id, @JsonKey(name: 'product_sku') required this.productSku, required this.amount, required this.quantity, @JsonKey(name: 'product_name') required this.productName, @JsonKey(name: 'price_at_purchase') required this.priceAtPurchase, required this.size}): super._();
  factory _RecieptLineItems.fromJson(Map<String, dynamic> json) => _$RecieptLineItemsFromJson(json);

@override@JsonKey(name: 'id') final  String id;
@override@JsonKey(name: 'product_sku') final  String productSku;
@override final  double amount;
@override final  int quantity;
@override@JsonKey(name: 'product_name') final  String productName;
@override@JsonKey(name: 'price_at_purchase') final  double priceAtPurchase;
@override final  String size;

/// Create a copy of RecieptLineItems
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecieptLineItemsCopyWith<_RecieptLineItems> get copyWith => __$RecieptLineItemsCopyWithImpl<_RecieptLineItems>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecieptLineItemsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecieptLineItems&&(identical(other.id, id) || other.id == id)&&(identical(other.productSku, productSku) || other.productSku == productSku)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.priceAtPurchase, priceAtPurchase) || other.priceAtPurchase == priceAtPurchase)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productSku,amount,quantity,productName,priceAtPurchase,size);

@override
String toString() {
  return 'RecieptLineItems(id: $id, productSku: $productSku, amount: $amount, quantity: $quantity, productName: $productName, priceAtPurchase: $priceAtPurchase, size: $size)';
}


}

/// @nodoc
abstract mixin class _$RecieptLineItemsCopyWith<$Res> implements $RecieptLineItemsCopyWith<$Res> {
  factory _$RecieptLineItemsCopyWith(_RecieptLineItems value, $Res Function(_RecieptLineItems) _then) = __$RecieptLineItemsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String id,@JsonKey(name: 'product_sku') String productSku, double amount, int quantity,@JsonKey(name: 'product_name') String productName,@JsonKey(name: 'price_at_purchase') double priceAtPurchase, String size
});




}
/// @nodoc
class __$RecieptLineItemsCopyWithImpl<$Res>
    implements _$RecieptLineItemsCopyWith<$Res> {
  __$RecieptLineItemsCopyWithImpl(this._self, this._then);

  final _RecieptLineItems _self;
  final $Res Function(_RecieptLineItems) _then;

/// Create a copy of RecieptLineItems
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productSku = null,Object? amount = null,Object? quantity = null,Object? productName = null,Object? priceAtPurchase = null,Object? size = null,}) {
  return _then(_RecieptLineItems(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,productSku: null == productSku ? _self.productSku : productSku // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,priceAtPurchase: null == priceAtPurchase ? _self.priceAtPurchase : priceAtPurchase // ignore: cast_nullable_to_non_nullable
as double,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
