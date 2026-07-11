// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_variant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductVariant {

 String get id;@JsonKey(name: 'type') String? get size; String get sku;@JsonKey(name: 'pricing_rules') List<PricingRule> get pricingRules;@JsonKey(name: 'discount') ProductDiscount? get discountedPrice;
/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductVariantCopyWith<ProductVariant> get copyWith => _$ProductVariantCopyWithImpl<ProductVariant>(this as ProductVariant, _$identity);

  /// Serializes this ProductVariant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductVariant&&(identical(other.id, id) || other.id == id)&&(identical(other.size, size) || other.size == size)&&(identical(other.sku, sku) || other.sku == sku)&&const DeepCollectionEquality().equals(other.pricingRules, pricingRules)&&(identical(other.discountedPrice, discountedPrice) || other.discountedPrice == discountedPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,size,sku,const DeepCollectionEquality().hash(pricingRules),discountedPrice);

@override
String toString() {
  return 'ProductVariant(id: $id, size: $size, sku: $sku, pricingRules: $pricingRules, discountedPrice: $discountedPrice)';
}


}

/// @nodoc
abstract mixin class $ProductVariantCopyWith<$Res>  {
  factory $ProductVariantCopyWith(ProductVariant value, $Res Function(ProductVariant) _then) = _$ProductVariantCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'type') String? size, String sku,@JsonKey(name: 'pricing_rules') List<PricingRule> pricingRules,@JsonKey(name: 'discount') ProductDiscount? discountedPrice
});


$ProductDiscountCopyWith<$Res>? get discountedPrice;

}
/// @nodoc
class _$ProductVariantCopyWithImpl<$Res>
    implements $ProductVariantCopyWith<$Res> {
  _$ProductVariantCopyWithImpl(this._self, this._then);

  final ProductVariant _self;
  final $Res Function(ProductVariant) _then;

/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? size = freezed,Object? sku = null,Object? pricingRules = null,Object? discountedPrice = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,sku: null == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String,pricingRules: null == pricingRules ? _self.pricingRules : pricingRules // ignore: cast_nullable_to_non_nullable
as List<PricingRule>,discountedPrice: freezed == discountedPrice ? _self.discountedPrice : discountedPrice // ignore: cast_nullable_to_non_nullable
as ProductDiscount?,
  ));
}
/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDiscountCopyWith<$Res>? get discountedPrice {
    if (_self.discountedPrice == null) {
    return null;
  }

  return $ProductDiscountCopyWith<$Res>(_self.discountedPrice!, (value) {
    return _then(_self.copyWith(discountedPrice: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductVariant].
extension ProductVariantPatterns on ProductVariant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductVariant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductVariant value)  $default,){
final _that = this;
switch (_that) {
case _ProductVariant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductVariant value)?  $default,){
final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'type')  String? size,  String sku, @JsonKey(name: 'pricing_rules')  List<PricingRule> pricingRules, @JsonKey(name: 'discount')  ProductDiscount? discountedPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
return $default(_that.id,_that.size,_that.sku,_that.pricingRules,_that.discountedPrice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'type')  String? size,  String sku, @JsonKey(name: 'pricing_rules')  List<PricingRule> pricingRules, @JsonKey(name: 'discount')  ProductDiscount? discountedPrice)  $default,) {final _that = this;
switch (_that) {
case _ProductVariant():
return $default(_that.id,_that.size,_that.sku,_that.pricingRules,_that.discountedPrice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'type')  String? size,  String sku, @JsonKey(name: 'pricing_rules')  List<PricingRule> pricingRules, @JsonKey(name: 'discount')  ProductDiscount? discountedPrice)?  $default,) {final _that = this;
switch (_that) {
case _ProductVariant() when $default != null:
return $default(_that.id,_that.size,_that.sku,_that.pricingRules,_that.discountedPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductVariant implements ProductVariant {
   _ProductVariant({required this.id, @JsonKey(name: 'type') this.size, required this.sku, @JsonKey(name: 'pricing_rules') required final  List<PricingRule> pricingRules, @JsonKey(name: 'discount') this.discountedPrice}): _pricingRules = pricingRules;
  factory _ProductVariant.fromJson(Map<String, dynamic> json) => _$ProductVariantFromJson(json);

@override final  String id;
@override@JsonKey(name: 'type') final  String? size;
@override final  String sku;
 final  List<PricingRule> _pricingRules;
@override@JsonKey(name: 'pricing_rules') List<PricingRule> get pricingRules {
  if (_pricingRules is EqualUnmodifiableListView) return _pricingRules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pricingRules);
}

@override@JsonKey(name: 'discount') final  ProductDiscount? discountedPrice;

/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductVariantCopyWith<_ProductVariant> get copyWith => __$ProductVariantCopyWithImpl<_ProductVariant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductVariantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductVariant&&(identical(other.id, id) || other.id == id)&&(identical(other.size, size) || other.size == size)&&(identical(other.sku, sku) || other.sku == sku)&&const DeepCollectionEquality().equals(other._pricingRules, _pricingRules)&&(identical(other.discountedPrice, discountedPrice) || other.discountedPrice == discountedPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,size,sku,const DeepCollectionEquality().hash(_pricingRules),discountedPrice);

@override
String toString() {
  return 'ProductVariant(id: $id, size: $size, sku: $sku, pricingRules: $pricingRules, discountedPrice: $discountedPrice)';
}


}

/// @nodoc
abstract mixin class _$ProductVariantCopyWith<$Res> implements $ProductVariantCopyWith<$Res> {
  factory _$ProductVariantCopyWith(_ProductVariant value, $Res Function(_ProductVariant) _then) = __$ProductVariantCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'type') String? size, String sku,@JsonKey(name: 'pricing_rules') List<PricingRule> pricingRules,@JsonKey(name: 'discount') ProductDiscount? discountedPrice
});


@override $ProductDiscountCopyWith<$Res>? get discountedPrice;

}
/// @nodoc
class __$ProductVariantCopyWithImpl<$Res>
    implements _$ProductVariantCopyWith<$Res> {
  __$ProductVariantCopyWithImpl(this._self, this._then);

  final _ProductVariant _self;
  final $Res Function(_ProductVariant) _then;

/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? size = freezed,Object? sku = null,Object? pricingRules = null,Object? discountedPrice = freezed,}) {
  return _then(_ProductVariant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as String?,sku: null == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String,pricingRules: null == pricingRules ? _self._pricingRules : pricingRules // ignore: cast_nullable_to_non_nullable
as List<PricingRule>,discountedPrice: freezed == discountedPrice ? _self.discountedPrice : discountedPrice // ignore: cast_nullable_to_non_nullable
as ProductDiscount?,
  ));
}

/// Create a copy of ProductVariant
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductDiscountCopyWith<$Res>? get discountedPrice {
    if (_self.discountedPrice == null) {
    return null;
  }

  return $ProductDiscountCopyWith<$Res>(_self.discountedPrice!, (value) {
    return _then(_self.copyWith(discountedPrice: value));
  });
}
}

// dart format on
