// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_discount.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductDiscount {

@JsonKey(name: 'treshold_quantity') int get thresholdQuantity;@JsonKey(name: 'discount_amount') double get discountAmount;
/// Create a copy of ProductDiscount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDiscountCopyWith<ProductDiscount> get copyWith => _$ProductDiscountCopyWithImpl<ProductDiscount>(this as ProductDiscount, _$identity);

  /// Serializes this ProductDiscount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDiscount&&(identical(other.thresholdQuantity, thresholdQuantity) || other.thresholdQuantity == thresholdQuantity)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,thresholdQuantity,discountAmount);

@override
String toString() {
  return 'ProductDiscount(thresholdQuantity: $thresholdQuantity, discountAmount: $discountAmount)';
}


}

/// @nodoc
abstract mixin class $ProductDiscountCopyWith<$Res>  {
  factory $ProductDiscountCopyWith(ProductDiscount value, $Res Function(ProductDiscount) _then) = _$ProductDiscountCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'treshold_quantity') int thresholdQuantity,@JsonKey(name: 'discount_amount') double discountAmount
});




}
/// @nodoc
class _$ProductDiscountCopyWithImpl<$Res>
    implements $ProductDiscountCopyWith<$Res> {
  _$ProductDiscountCopyWithImpl(this._self, this._then);

  final ProductDiscount _self;
  final $Res Function(ProductDiscount) _then;

/// Create a copy of ProductDiscount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? thresholdQuantity = null,Object? discountAmount = null,}) {
  return _then(_self.copyWith(
thresholdQuantity: null == thresholdQuantity ? _self.thresholdQuantity : thresholdQuantity // ignore: cast_nullable_to_non_nullable
as int,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductDiscount].
extension ProductDiscountPatterns on ProductDiscount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDiscount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDiscount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDiscount value)  $default,){
final _that = this;
switch (_that) {
case _ProductDiscount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDiscount value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDiscount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'treshold_quantity')  int thresholdQuantity, @JsonKey(name: 'discount_amount')  double discountAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDiscount() when $default != null:
return $default(_that.thresholdQuantity,_that.discountAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'treshold_quantity')  int thresholdQuantity, @JsonKey(name: 'discount_amount')  double discountAmount)  $default,) {final _that = this;
switch (_that) {
case _ProductDiscount():
return $default(_that.thresholdQuantity,_that.discountAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'treshold_quantity')  int thresholdQuantity, @JsonKey(name: 'discount_amount')  double discountAmount)?  $default,) {final _that = this;
switch (_that) {
case _ProductDiscount() when $default != null:
return $default(_that.thresholdQuantity,_that.discountAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDiscount implements ProductDiscount {
   _ProductDiscount({@JsonKey(name: 'treshold_quantity') required this.thresholdQuantity, @JsonKey(name: 'discount_amount') required this.discountAmount});
  factory _ProductDiscount.fromJson(Map<String, dynamic> json) => _$ProductDiscountFromJson(json);

@override@JsonKey(name: 'treshold_quantity') final  int thresholdQuantity;
@override@JsonKey(name: 'discount_amount') final  double discountAmount;

/// Create a copy of ProductDiscount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDiscountCopyWith<_ProductDiscount> get copyWith => __$ProductDiscountCopyWithImpl<_ProductDiscount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDiscountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDiscount&&(identical(other.thresholdQuantity, thresholdQuantity) || other.thresholdQuantity == thresholdQuantity)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,thresholdQuantity,discountAmount);

@override
String toString() {
  return 'ProductDiscount(thresholdQuantity: $thresholdQuantity, discountAmount: $discountAmount)';
}


}

/// @nodoc
abstract mixin class _$ProductDiscountCopyWith<$Res> implements $ProductDiscountCopyWith<$Res> {
  factory _$ProductDiscountCopyWith(_ProductDiscount value, $Res Function(_ProductDiscount) _then) = __$ProductDiscountCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'treshold_quantity') int thresholdQuantity,@JsonKey(name: 'discount_amount') double discountAmount
});




}
/// @nodoc
class __$ProductDiscountCopyWithImpl<$Res>
    implements _$ProductDiscountCopyWith<$Res> {
  __$ProductDiscountCopyWithImpl(this._self, this._then);

  final _ProductDiscount _self;
  final $Res Function(_ProductDiscount) _then;

/// Create a copy of ProductDiscount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? thresholdQuantity = null,Object? discountAmount = null,}) {
  return _then(_ProductDiscount(
thresholdQuantity: null == thresholdQuantity ? _self.thresholdQuantity : thresholdQuantity // ignore: cast_nullable_to_non_nullable
as int,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
