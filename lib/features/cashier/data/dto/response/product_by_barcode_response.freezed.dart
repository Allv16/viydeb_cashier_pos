// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_by_barcode_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductByBarcodeResponse {

 String get message;@JsonKey(name: 'data') Product get product;
/// Create a copy of ProductByBarcodeResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductByBarcodeResponseCopyWith<ProductByBarcodeResponse> get copyWith => _$ProductByBarcodeResponseCopyWithImpl<ProductByBarcodeResponse>(this as ProductByBarcodeResponse, _$identity);

  /// Serializes this ProductByBarcodeResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductByBarcodeResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.product, product) || other.product == product));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,product);

@override
String toString() {
  return 'ProductByBarcodeResponse(message: $message, product: $product)';
}


}

/// @nodoc
abstract mixin class $ProductByBarcodeResponseCopyWith<$Res>  {
  factory $ProductByBarcodeResponseCopyWith(ProductByBarcodeResponse value, $Res Function(ProductByBarcodeResponse) _then) = _$ProductByBarcodeResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') Product product
});


$ProductCopyWith<$Res> get product;

}
/// @nodoc
class _$ProductByBarcodeResponseCopyWithImpl<$Res>
    implements $ProductByBarcodeResponseCopyWith<$Res> {
  _$ProductByBarcodeResponseCopyWithImpl(this._self, this._then);

  final ProductByBarcodeResponse _self;
  final $Res Function(ProductByBarcodeResponse) _then;

/// Create a copy of ProductByBarcodeResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? product = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,
  ));
}
/// Create a copy of ProductByBarcodeResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get product {
  
  return $ProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductByBarcodeResponse].
extension ProductByBarcodeResponsePatterns on ProductByBarcodeResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductByBarcodeResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductByBarcodeResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductByBarcodeResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductByBarcodeResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductByBarcodeResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductByBarcodeResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  Product product)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductByBarcodeResponse() when $default != null:
return $default(_that.message,_that.product);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  Product product)  $default,) {final _that = this;
switch (_that) {
case _ProductByBarcodeResponse():
return $default(_that.message,_that.product);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  Product product)?  $default,) {final _that = this;
switch (_that) {
case _ProductByBarcodeResponse() when $default != null:
return $default(_that.message,_that.product);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductByBarcodeResponse implements ProductByBarcodeResponse {
   _ProductByBarcodeResponse({required this.message, @JsonKey(name: 'data') required this.product});
  factory _ProductByBarcodeResponse.fromJson(Map<String, dynamic> json) => _$ProductByBarcodeResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: 'data') final  Product product;

/// Create a copy of ProductByBarcodeResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductByBarcodeResponseCopyWith<_ProductByBarcodeResponse> get copyWith => __$ProductByBarcodeResponseCopyWithImpl<_ProductByBarcodeResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductByBarcodeResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductByBarcodeResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.product, product) || other.product == product));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,product);

@override
String toString() {
  return 'ProductByBarcodeResponse(message: $message, product: $product)';
}


}

/// @nodoc
abstract mixin class _$ProductByBarcodeResponseCopyWith<$Res> implements $ProductByBarcodeResponseCopyWith<$Res> {
  factory _$ProductByBarcodeResponseCopyWith(_ProductByBarcodeResponse value, $Res Function(_ProductByBarcodeResponse) _then) = __$ProductByBarcodeResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') Product product
});


@override $ProductCopyWith<$Res> get product;

}
/// @nodoc
class __$ProductByBarcodeResponseCopyWithImpl<$Res>
    implements _$ProductByBarcodeResponseCopyWith<$Res> {
  __$ProductByBarcodeResponseCopyWithImpl(this._self, this._then);

  final _ProductByBarcodeResponse _self;
  final $Res Function(_ProductByBarcodeResponse) _then;

/// Create a copy of ProductByBarcodeResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? product = null,}) {
  return _then(_ProductByBarcodeResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,
  ));
}

/// Create a copy of ProductByBarcodeResponse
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
