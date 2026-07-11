// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exchange_item_confirmation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExchangeItemConfirmation {

@JsonKey(name: "product_sku") String get productSku;@JsonKey(name: "product_name") String get productName;@JsonKey(name: "quantity") int get quantity;@JsonKey(name: "price") double get price;@JsonKey(name: "size") String? get size;@JsonKey(name: "sub_total") double get subTotal;
/// Create a copy of ExchangeItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangeItemConfirmationCopyWith<ExchangeItemConfirmation> get copyWith => _$ExchangeItemConfirmationCopyWithImpl<ExchangeItemConfirmation>(this as ExchangeItemConfirmation, _$identity);

  /// Serializes this ExchangeItemConfirmation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeItemConfirmation&&(identical(other.productSku, productSku) || other.productSku == productSku)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.size, size) || other.size == size)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productSku,productName,quantity,price,size,subTotal);

@override
String toString() {
  return 'ExchangeItemConfirmation(productSku: $productSku, productName: $productName, quantity: $quantity, price: $price, size: $size, subTotal: $subTotal)';
}


}

/// @nodoc
abstract mixin class $ExchangeItemConfirmationCopyWith<$Res>  {
  factory $ExchangeItemConfirmationCopyWith(ExchangeItemConfirmation value, $Res Function(ExchangeItemConfirmation) _then) = _$ExchangeItemConfirmationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "product_sku") String productSku,@JsonKey(name: "product_name") String productName,@JsonKey(name: "quantity") int quantity,@JsonKey(name: "price") double price,@JsonKey(name: "size") String? size,@JsonKey(name: "sub_total") double subTotal
});




}
/// @nodoc
class _$ExchangeItemConfirmationCopyWithImpl<$Res>
    implements $ExchangeItemConfirmationCopyWith<$Res> {
  _$ExchangeItemConfirmationCopyWithImpl(this._self, this._then);

  final ExchangeItemConfirmation _self;
  final $Res Function(ExchangeItemConfirmation) _then;

/// Create a copy of ExchangeItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productSku = null,Object? productName = null,Object? quantity = null,Object? price = null,Object? size = freezed,Object? subTotal = null,}) {
  return _then(_self.copyWith(
productSku: null == productSku ? _self.productSku : productSku // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ExchangeItemConfirmation].
extension ExchangeItemConfirmationPatterns on ExchangeItemConfirmation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExchangeItemConfirmation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExchangeItemConfirmation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExchangeItemConfirmation value)  $default,){
final _that = this;
switch (_that) {
case _ExchangeItemConfirmation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExchangeItemConfirmation value)?  $default,){
final _that = this;
switch (_that) {
case _ExchangeItemConfirmation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "product_sku")  String productSku, @JsonKey(name: "product_name")  String productName, @JsonKey(name: "quantity")  int quantity, @JsonKey(name: "price")  double price, @JsonKey(name: "size")  String? size, @JsonKey(name: "sub_total")  double subTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExchangeItemConfirmation() when $default != null:
return $default(_that.productSku,_that.productName,_that.quantity,_that.price,_that.size,_that.subTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "product_sku")  String productSku, @JsonKey(name: "product_name")  String productName, @JsonKey(name: "quantity")  int quantity, @JsonKey(name: "price")  double price, @JsonKey(name: "size")  String? size, @JsonKey(name: "sub_total")  double subTotal)  $default,) {final _that = this;
switch (_that) {
case _ExchangeItemConfirmation():
return $default(_that.productSku,_that.productName,_that.quantity,_that.price,_that.size,_that.subTotal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "product_sku")  String productSku, @JsonKey(name: "product_name")  String productName, @JsonKey(name: "quantity")  int quantity, @JsonKey(name: "price")  double price, @JsonKey(name: "size")  String? size, @JsonKey(name: "sub_total")  double subTotal)?  $default,) {final _that = this;
switch (_that) {
case _ExchangeItemConfirmation() when $default != null:
return $default(_that.productSku,_that.productName,_that.quantity,_that.price,_that.size,_that.subTotal);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ExchangeItemConfirmation extends ExchangeItemConfirmation {
   _ExchangeItemConfirmation({@JsonKey(name: "product_sku") required this.productSku, @JsonKey(name: "product_name") required this.productName, @JsonKey(name: "quantity") required this.quantity, @JsonKey(name: "price") required this.price, @JsonKey(name: "size") this.size, @JsonKey(name: "sub_total") required this.subTotal}): super._();
  factory _ExchangeItemConfirmation.fromJson(Map<String, dynamic> json) => _$ExchangeItemConfirmationFromJson(json);

@override@JsonKey(name: "product_sku") final  String productSku;
@override@JsonKey(name: "product_name") final  String productName;
@override@JsonKey(name: "quantity") final  int quantity;
@override@JsonKey(name: "price") final  double price;
@override@JsonKey(name: "size") final  String? size;
@override@JsonKey(name: "sub_total") final  double subTotal;

/// Create a copy of ExchangeItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExchangeItemConfirmationCopyWith<_ExchangeItemConfirmation> get copyWith => __$ExchangeItemConfirmationCopyWithImpl<_ExchangeItemConfirmation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExchangeItemConfirmationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExchangeItemConfirmation&&(identical(other.productSku, productSku) || other.productSku == productSku)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.size, size) || other.size == size)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productSku,productName,quantity,price,size,subTotal);

@override
String toString() {
  return 'ExchangeItemConfirmation(productSku: $productSku, productName: $productName, quantity: $quantity, price: $price, size: $size, subTotal: $subTotal)';
}


}

/// @nodoc
abstract mixin class _$ExchangeItemConfirmationCopyWith<$Res> implements $ExchangeItemConfirmationCopyWith<$Res> {
  factory _$ExchangeItemConfirmationCopyWith(_ExchangeItemConfirmation value, $Res Function(_ExchangeItemConfirmation) _then) = __$ExchangeItemConfirmationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "product_sku") String productSku,@JsonKey(name: "product_name") String productName,@JsonKey(name: "quantity") int quantity,@JsonKey(name: "price") double price,@JsonKey(name: "size") String? size,@JsonKey(name: "sub_total") double subTotal
});




}
/// @nodoc
class __$ExchangeItemConfirmationCopyWithImpl<$Res>
    implements _$ExchangeItemConfirmationCopyWith<$Res> {
  __$ExchangeItemConfirmationCopyWithImpl(this._self, this._then);

  final _ExchangeItemConfirmation _self;
  final $Res Function(_ExchangeItemConfirmation) _then;

/// Create a copy of ExchangeItemConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productSku = null,Object? productName = null,Object? quantity = null,Object? price = null,Object? size = freezed,Object? subTotal = null,}) {
  return _then(_ExchangeItemConfirmation(
productSku: null == productSku ? _self.productSku : productSku // ignore: cast_nullable_to_non_nullable
as String,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,subTotal: null == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
