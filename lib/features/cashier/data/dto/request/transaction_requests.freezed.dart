// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_requests.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionConfirmationRequest {

@JsonKey(name: 'typed_discount') double get typedDiscount;@JsonKey(name: 'products') List<ProductLineRequest> get products;@JsonKey(name: 'member_id') String? get memberId;
/// Create a copy of TransactionConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionConfirmationRequestCopyWith<TransactionConfirmationRequest> get copyWith => _$TransactionConfirmationRequestCopyWithImpl<TransactionConfirmationRequest>(this as TransactionConfirmationRequest, _$identity);

  /// Serializes this TransactionConfirmationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionConfirmationRequest&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&const DeepCollectionEquality().equals(other.products, products)&&(identical(other.memberId, memberId) || other.memberId == memberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,typedDiscount,const DeepCollectionEquality().hash(products),memberId);

@override
String toString() {
  return 'TransactionConfirmationRequest(typedDiscount: $typedDiscount, products: $products, memberId: $memberId)';
}


}

/// @nodoc
abstract mixin class $TransactionConfirmationRequestCopyWith<$Res>  {
  factory $TransactionConfirmationRequestCopyWith(TransactionConfirmationRequest value, $Res Function(TransactionConfirmationRequest) _then) = _$TransactionConfirmationRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'products') List<ProductLineRequest> products,@JsonKey(name: 'member_id') String? memberId
});




}
/// @nodoc
class _$TransactionConfirmationRequestCopyWithImpl<$Res>
    implements $TransactionConfirmationRequestCopyWith<$Res> {
  _$TransactionConfirmationRequestCopyWithImpl(this._self, this._then);

  final TransactionConfirmationRequest _self;
  final $Res Function(TransactionConfirmationRequest) _then;

/// Create a copy of TransactionConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? typedDiscount = null,Object? products = null,Object? memberId = freezed,}) {
  return _then(_self.copyWith(
typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionConfirmationRequest].
extension TransactionConfirmationRequestPatterns on TransactionConfirmationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionConfirmationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionConfirmationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionConfirmationRequest value)  $default,){
final _that = this;
switch (_that) {
case _TransactionConfirmationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionConfirmationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionConfirmationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'products')  List<ProductLineRequest> products, @JsonKey(name: 'member_id')  String? memberId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionConfirmationRequest() when $default != null:
return $default(_that.typedDiscount,_that.products,_that.memberId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'products')  List<ProductLineRequest> products, @JsonKey(name: 'member_id')  String? memberId)  $default,) {final _that = this;
switch (_that) {
case _TransactionConfirmationRequest():
return $default(_that.typedDiscount,_that.products,_that.memberId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'products')  List<ProductLineRequest> products, @JsonKey(name: 'member_id')  String? memberId)?  $default,) {final _that = this;
switch (_that) {
case _TransactionConfirmationRequest() when $default != null:
return $default(_that.typedDiscount,_that.products,_that.memberId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TransactionConfirmationRequest implements TransactionConfirmationRequest {
   _TransactionConfirmationRequest({@JsonKey(name: 'typed_discount') required this.typedDiscount, @JsonKey(name: 'products') required final  List<ProductLineRequest> products, @JsonKey(name: 'member_id') this.memberId}): _products = products;
  factory _TransactionConfirmationRequest.fromJson(Map<String, dynamic> json) => _$TransactionConfirmationRequestFromJson(json);

@override@JsonKey(name: 'typed_discount') final  double typedDiscount;
 final  List<ProductLineRequest> _products;
@override@JsonKey(name: 'products') List<ProductLineRequest> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override@JsonKey(name: 'member_id') final  String? memberId;

/// Create a copy of TransactionConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionConfirmationRequestCopyWith<_TransactionConfirmationRequest> get copyWith => __$TransactionConfirmationRequestCopyWithImpl<_TransactionConfirmationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionConfirmationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionConfirmationRequest&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.memberId, memberId) || other.memberId == memberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,typedDiscount,const DeepCollectionEquality().hash(_products),memberId);

@override
String toString() {
  return 'TransactionConfirmationRequest(typedDiscount: $typedDiscount, products: $products, memberId: $memberId)';
}


}

/// @nodoc
abstract mixin class _$TransactionConfirmationRequestCopyWith<$Res> implements $TransactionConfirmationRequestCopyWith<$Res> {
  factory _$TransactionConfirmationRequestCopyWith(_TransactionConfirmationRequest value, $Res Function(_TransactionConfirmationRequest) _then) = __$TransactionConfirmationRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'products') List<ProductLineRequest> products,@JsonKey(name: 'member_id') String? memberId
});




}
/// @nodoc
class __$TransactionConfirmationRequestCopyWithImpl<$Res>
    implements _$TransactionConfirmationRequestCopyWith<$Res> {
  __$TransactionConfirmationRequestCopyWithImpl(this._self, this._then);

  final _TransactionConfirmationRequest _self;
  final $Res Function(_TransactionConfirmationRequest) _then;

/// Create a copy of TransactionConfirmationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? typedDiscount = null,Object? products = null,Object? memberId = freezed,}) {
  return _then(_TransactionConfirmationRequest(
typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TransactionCreateRequest {

@JsonKey(name: 'products') List<ProductLineRequest> get products;@JsonKey(name: 'payment_method') PaymentMethod get paymentMethod;@JsonKey(name: 'typed_discount') double get typedDiscount;@JsonKey(name: 'amount_paid') double get amountPaid;@JsonKey(name: 'store_id') String get storeId;@JsonKey(name: 'member_id') String? get memberId;
/// Create a copy of TransactionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionCreateRequestCopyWith<TransactionCreateRequest> get copyWith => _$TransactionCreateRequestCopyWithImpl<TransactionCreateRequest>(this as TransactionCreateRequest, _$identity);

  /// Serializes this TransactionCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionCreateRequest&&const DeepCollectionEquality().equals(other.products, products)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.memberId, memberId) || other.memberId == memberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(products),paymentMethod,typedDiscount,amountPaid,storeId,memberId);

@override
String toString() {
  return 'TransactionCreateRequest(products: $products, paymentMethod: $paymentMethod, typedDiscount: $typedDiscount, amountPaid: $amountPaid, storeId: $storeId, memberId: $memberId)';
}


}

/// @nodoc
abstract mixin class $TransactionCreateRequestCopyWith<$Res>  {
  factory $TransactionCreateRequestCopyWith(TransactionCreateRequest value, $Res Function(TransactionCreateRequest) _then) = _$TransactionCreateRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'products') List<ProductLineRequest> products,@JsonKey(name: 'payment_method') PaymentMethod paymentMethod,@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'amount_paid') double amountPaid,@JsonKey(name: 'store_id') String storeId,@JsonKey(name: 'member_id') String? memberId
});




}
/// @nodoc
class _$TransactionCreateRequestCopyWithImpl<$Res>
    implements $TransactionCreateRequestCopyWith<$Res> {
  _$TransactionCreateRequestCopyWithImpl(this._self, this._then);

  final TransactionCreateRequest _self;
  final $Res Function(TransactionCreateRequest) _then;

/// Create a copy of TransactionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? paymentMethod = null,Object? typedDiscount = null,Object? amountPaid = null,Object? storeId = null,Object? memberId = freezed,}) {
  return _then(_self.copyWith(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,storeId: null == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionCreateRequest].
extension TransactionCreateRequestPatterns on TransactionCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _TransactionCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'products')  List<ProductLineRequest> products, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'store_id')  String storeId, @JsonKey(name: 'member_id')  String? memberId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionCreateRequest() when $default != null:
return $default(_that.products,_that.paymentMethod,_that.typedDiscount,_that.amountPaid,_that.storeId,_that.memberId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'products')  List<ProductLineRequest> products, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'store_id')  String storeId, @JsonKey(name: 'member_id')  String? memberId)  $default,) {final _that = this;
switch (_that) {
case _TransactionCreateRequest():
return $default(_that.products,_that.paymentMethod,_that.typedDiscount,_that.amountPaid,_that.storeId,_that.memberId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'products')  List<ProductLineRequest> products, @JsonKey(name: 'payment_method')  PaymentMethod paymentMethod, @JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'store_id')  String storeId, @JsonKey(name: 'member_id')  String? memberId)?  $default,) {final _that = this;
switch (_that) {
case _TransactionCreateRequest() when $default != null:
return $default(_that.products,_that.paymentMethod,_that.typedDiscount,_that.amountPaid,_that.storeId,_that.memberId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TransactionCreateRequest implements TransactionCreateRequest {
   _TransactionCreateRequest({@JsonKey(name: 'products') required final  List<ProductLineRequest> products, @JsonKey(name: 'payment_method') required this.paymentMethod, @JsonKey(name: 'typed_discount') required this.typedDiscount, @JsonKey(name: 'amount_paid') required this.amountPaid, @JsonKey(name: 'store_id') required this.storeId, @JsonKey(name: 'member_id') this.memberId}): _products = products;
  factory _TransactionCreateRequest.fromJson(Map<String, dynamic> json) => _$TransactionCreateRequestFromJson(json);

 final  List<ProductLineRequest> _products;
@override@JsonKey(name: 'products') List<ProductLineRequest> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override@JsonKey(name: 'payment_method') final  PaymentMethod paymentMethod;
@override@JsonKey(name: 'typed_discount') final  double typedDiscount;
@override@JsonKey(name: 'amount_paid') final  double amountPaid;
@override@JsonKey(name: 'store_id') final  String storeId;
@override@JsonKey(name: 'member_id') final  String? memberId;

/// Create a copy of TransactionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionCreateRequestCopyWith<_TransactionCreateRequest> get copyWith => __$TransactionCreateRequestCopyWithImpl<_TransactionCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionCreateRequest&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.storeId, storeId) || other.storeId == storeId)&&(identical(other.memberId, memberId) || other.memberId == memberId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),paymentMethod,typedDiscount,amountPaid,storeId,memberId);

@override
String toString() {
  return 'TransactionCreateRequest(products: $products, paymentMethod: $paymentMethod, typedDiscount: $typedDiscount, amountPaid: $amountPaid, storeId: $storeId, memberId: $memberId)';
}


}

/// @nodoc
abstract mixin class _$TransactionCreateRequestCopyWith<$Res> implements $TransactionCreateRequestCopyWith<$Res> {
  factory _$TransactionCreateRequestCopyWith(_TransactionCreateRequest value, $Res Function(_TransactionCreateRequest) _then) = __$TransactionCreateRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'products') List<ProductLineRequest> products,@JsonKey(name: 'payment_method') PaymentMethod paymentMethod,@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'amount_paid') double amountPaid,@JsonKey(name: 'store_id') String storeId,@JsonKey(name: 'member_id') String? memberId
});




}
/// @nodoc
class __$TransactionCreateRequestCopyWithImpl<$Res>
    implements _$TransactionCreateRequestCopyWith<$Res> {
  __$TransactionCreateRequestCopyWithImpl(this._self, this._then);

  final _TransactionCreateRequest _self;
  final $Res Function(_TransactionCreateRequest) _then;

/// Create a copy of TransactionCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? paymentMethod = null,Object? typedDiscount = null,Object? amountPaid = null,Object? storeId = null,Object? memberId = freezed,}) {
  return _then(_TransactionCreateRequest(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,storeId: null == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String,memberId: freezed == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProductLineRequest {

@JsonKey(name: 'product_id') String get productId;@JsonKey(name: 'quantity') int get quantity;
/// Create a copy of ProductLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductLineRequestCopyWith<ProductLineRequest> get copyWith => _$ProductLineRequestCopyWithImpl<ProductLineRequest>(this as ProductLineRequest, _$identity);

  /// Serializes this ProductLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductLineRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,quantity);

@override
String toString() {
  return 'ProductLineRequest(productId: $productId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $ProductLineRequestCopyWith<$Res>  {
  factory $ProductLineRequestCopyWith(ProductLineRequest value, $Res Function(ProductLineRequest) _then) = _$ProductLineRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'product_id') String productId,@JsonKey(name: 'quantity') int quantity
});




}
/// @nodoc
class _$ProductLineRequestCopyWithImpl<$Res>
    implements $ProductLineRequestCopyWith<$Res> {
  _$ProductLineRequestCopyWithImpl(this._self, this._then);

  final ProductLineRequest _self;
  final $Res Function(ProductLineRequest) _then;

/// Create a copy of ProductLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductLineRequest].
extension ProductLineRequestPatterns on ProductLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _ProductLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ProductLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'product_id')  String productId, @JsonKey(name: 'quantity')  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductLineRequest() when $default != null:
return $default(_that.productId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'product_id')  String productId, @JsonKey(name: 'quantity')  int quantity)  $default,) {final _that = this;
switch (_that) {
case _ProductLineRequest():
return $default(_that.productId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'product_id')  String productId, @JsonKey(name: 'quantity')  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _ProductLineRequest() when $default != null:
return $default(_that.productId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductLineRequest implements ProductLineRequest {
   _ProductLineRequest({@JsonKey(name: 'product_id') required this.productId, @JsonKey(name: 'quantity') required this.quantity});
  factory _ProductLineRequest.fromJson(Map<String, dynamic> json) => _$ProductLineRequestFromJson(json);

@override@JsonKey(name: 'product_id') final  String productId;
@override@JsonKey(name: 'quantity') final  int quantity;

/// Create a copy of ProductLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductLineRequestCopyWith<_ProductLineRequest> get copyWith => __$ProductLineRequestCopyWithImpl<_ProductLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductLineRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,productId,quantity);

@override
String toString() {
  return 'ProductLineRequest(productId: $productId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ProductLineRequestCopyWith<$Res> implements $ProductLineRequestCopyWith<$Res> {
  factory _$ProductLineRequestCopyWith(_ProductLineRequest value, $Res Function(_ProductLineRequest) _then) = __$ProductLineRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'product_id') String productId,@JsonKey(name: 'quantity') int quantity
});




}
/// @nodoc
class __$ProductLineRequestCopyWithImpl<$Res>
    implements _$ProductLineRequestCopyWith<$Res> {
  __$ProductLineRequestCopyWithImpl(this._self, this._then);

  final _ProductLineRequest _self;
  final $Res Function(_ProductLineRequest) _then;

/// Create a copy of ProductLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? quantity = null,}) {
  return _then(_ProductLineRequest(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
