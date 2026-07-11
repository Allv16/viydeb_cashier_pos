// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_transaction_by_invoice_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetTransactionByInvoiceResponse {

 String get message;@JsonKey(name: 'data') Transaction get transactions;
/// Create a copy of GetTransactionByInvoiceResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetTransactionByInvoiceResponseCopyWith<GetTransactionByInvoiceResponse> get copyWith => _$GetTransactionByInvoiceResponseCopyWithImpl<GetTransactionByInvoiceResponse>(this as GetTransactionByInvoiceResponse, _$identity);

  /// Serializes this GetTransactionByInvoiceResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetTransactionByInvoiceResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.transactions, transactions) || other.transactions == transactions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,transactions);

@override
String toString() {
  return 'GetTransactionByInvoiceResponse(message: $message, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class $GetTransactionByInvoiceResponseCopyWith<$Res>  {
  factory $GetTransactionByInvoiceResponseCopyWith(GetTransactionByInvoiceResponse value, $Res Function(GetTransactionByInvoiceResponse) _then) = _$GetTransactionByInvoiceResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') Transaction transactions
});


$TransactionCopyWith<$Res> get transactions;

}
/// @nodoc
class _$GetTransactionByInvoiceResponseCopyWithImpl<$Res>
    implements $GetTransactionByInvoiceResponseCopyWith<$Res> {
  _$GetTransactionByInvoiceResponseCopyWithImpl(this._self, this._then);

  final GetTransactionByInvoiceResponse _self;
  final $Res Function(GetTransactionByInvoiceResponse) _then;

/// Create a copy of GetTransactionByInvoiceResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? transactions = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as Transaction,
  ));
}
/// Create a copy of GetTransactionByInvoiceResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionCopyWith<$Res> get transactions {
  
  return $TransactionCopyWith<$Res>(_self.transactions, (value) {
    return _then(_self.copyWith(transactions: value));
  });
}
}


/// Adds pattern-matching-related methods to [GetTransactionByInvoiceResponse].
extension GetTransactionByInvoiceResponsePatterns on GetTransactionByInvoiceResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetTransactionByInvoiceResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetTransactionByInvoiceResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetTransactionByInvoiceResponse value)  $default,){
final _that = this;
switch (_that) {
case _GetTransactionByInvoiceResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetTransactionByInvoiceResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GetTransactionByInvoiceResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  Transaction transactions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetTransactionByInvoiceResponse() when $default != null:
return $default(_that.message,_that.transactions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  Transaction transactions)  $default,) {final _that = this;
switch (_that) {
case _GetTransactionByInvoiceResponse():
return $default(_that.message,_that.transactions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  Transaction transactions)?  $default,) {final _that = this;
switch (_that) {
case _GetTransactionByInvoiceResponse() when $default != null:
return $default(_that.message,_that.transactions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetTransactionByInvoiceResponse implements GetTransactionByInvoiceResponse {
   _GetTransactionByInvoiceResponse({required this.message, @JsonKey(name: 'data') required this.transactions});
  factory _GetTransactionByInvoiceResponse.fromJson(Map<String, dynamic> json) => _$GetTransactionByInvoiceResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: 'data') final  Transaction transactions;

/// Create a copy of GetTransactionByInvoiceResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetTransactionByInvoiceResponseCopyWith<_GetTransactionByInvoiceResponse> get copyWith => __$GetTransactionByInvoiceResponseCopyWithImpl<_GetTransactionByInvoiceResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetTransactionByInvoiceResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetTransactionByInvoiceResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.transactions, transactions) || other.transactions == transactions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,transactions);

@override
String toString() {
  return 'GetTransactionByInvoiceResponse(message: $message, transactions: $transactions)';
}


}

/// @nodoc
abstract mixin class _$GetTransactionByInvoiceResponseCopyWith<$Res> implements $GetTransactionByInvoiceResponseCopyWith<$Res> {
  factory _$GetTransactionByInvoiceResponseCopyWith(_GetTransactionByInvoiceResponse value, $Res Function(_GetTransactionByInvoiceResponse) _then) = __$GetTransactionByInvoiceResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') Transaction transactions
});


@override $TransactionCopyWith<$Res> get transactions;

}
/// @nodoc
class __$GetTransactionByInvoiceResponseCopyWithImpl<$Res>
    implements _$GetTransactionByInvoiceResponseCopyWith<$Res> {
  __$GetTransactionByInvoiceResponseCopyWithImpl(this._self, this._then);

  final _GetTransactionByInvoiceResponse _self;
  final $Res Function(_GetTransactionByInvoiceResponse) _then;

/// Create a copy of GetTransactionByInvoiceResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? transactions = null,}) {
  return _then(_GetTransactionByInvoiceResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as Transaction,
  ));
}

/// Create a copy of GetTransactionByInvoiceResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionCopyWith<$Res> get transactions {
  
  return $TransactionCopyWith<$Res>(_self.transactions, (value) {
    return _then(_self.copyWith(transactions: value));
  });
}
}

// dart format on
