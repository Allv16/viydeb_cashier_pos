// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_confirmation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
TransactionConfirmationResponse _$TransactionConfirmationResponseFromJson(
  Map<String, dynamic> json
) {
    return _TransactionResponse.fromJson(
      json
    );
}

/// @nodoc
mixin _$TransactionConfirmationResponse {

 String get message;@JsonKey(name: 'data') TransactionConfirmation get transactionConfirmation;
/// Create a copy of TransactionConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionConfirmationResponseCopyWith<TransactionConfirmationResponse> get copyWith => _$TransactionConfirmationResponseCopyWithImpl<TransactionConfirmationResponse>(this as TransactionConfirmationResponse, _$identity);

  /// Serializes this TransactionConfirmationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionConfirmationResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionConfirmation, transactionConfirmation) || other.transactionConfirmation == transactionConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,transactionConfirmation);

@override
String toString() {
  return 'TransactionConfirmationResponse(message: $message, transactionConfirmation: $transactionConfirmation)';
}


}

/// @nodoc
abstract mixin class $TransactionConfirmationResponseCopyWith<$Res>  {
  factory $TransactionConfirmationResponseCopyWith(TransactionConfirmationResponse value, $Res Function(TransactionConfirmationResponse) _then) = _$TransactionConfirmationResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') TransactionConfirmation transactionConfirmation
});


$TransactionConfirmationCopyWith<$Res> get transactionConfirmation;

}
/// @nodoc
class _$TransactionConfirmationResponseCopyWithImpl<$Res>
    implements $TransactionConfirmationResponseCopyWith<$Res> {
  _$TransactionConfirmationResponseCopyWithImpl(this._self, this._then);

  final TransactionConfirmationResponse _self;
  final $Res Function(TransactionConfirmationResponse) _then;

/// Create a copy of TransactionConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? transactionConfirmation = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,transactionConfirmation: null == transactionConfirmation ? _self.transactionConfirmation : transactionConfirmation // ignore: cast_nullable_to_non_nullable
as TransactionConfirmation,
  ));
}
/// Create a copy of TransactionConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionConfirmationCopyWith<$Res> get transactionConfirmation {
  
  return $TransactionConfirmationCopyWith<$Res>(_self.transactionConfirmation, (value) {
    return _then(_self.copyWith(transactionConfirmation: value));
  });
}
}


/// Adds pattern-matching-related methods to [TransactionConfirmationResponse].
extension TransactionConfirmationResponsePatterns on TransactionConfirmationResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionResponse value)  $default,){
final _that = this;
switch (_that) {
case _TransactionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  TransactionConfirmation transactionConfirmation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
return $default(_that.message,_that.transactionConfirmation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  TransactionConfirmation transactionConfirmation)  $default,) {final _that = this;
switch (_that) {
case _TransactionResponse():
return $default(_that.message,_that.transactionConfirmation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  TransactionConfirmation transactionConfirmation)?  $default,) {final _that = this;
switch (_that) {
case _TransactionResponse() when $default != null:
return $default(_that.message,_that.transactionConfirmation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionResponse implements TransactionConfirmationResponse {
   _TransactionResponse({required this.message, @JsonKey(name: 'data') required this.transactionConfirmation});
  factory _TransactionResponse.fromJson(Map<String, dynamic> json) => _$TransactionResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: 'data') final  TransactionConfirmation transactionConfirmation;

/// Create a copy of TransactionConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionResponseCopyWith<_TransactionResponse> get copyWith => __$TransactionResponseCopyWithImpl<_TransactionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.transactionConfirmation, transactionConfirmation) || other.transactionConfirmation == transactionConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,transactionConfirmation);

@override
String toString() {
  return 'TransactionConfirmationResponse(message: $message, transactionConfirmation: $transactionConfirmation)';
}


}

/// @nodoc
abstract mixin class _$TransactionResponseCopyWith<$Res> implements $TransactionConfirmationResponseCopyWith<$Res> {
  factory _$TransactionResponseCopyWith(_TransactionResponse value, $Res Function(_TransactionResponse) _then) = __$TransactionResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') TransactionConfirmation transactionConfirmation
});


@override $TransactionConfirmationCopyWith<$Res> get transactionConfirmation;

}
/// @nodoc
class __$TransactionResponseCopyWithImpl<$Res>
    implements _$TransactionResponseCopyWith<$Res> {
  __$TransactionResponseCopyWithImpl(this._self, this._then);

  final _TransactionResponse _self;
  final $Res Function(_TransactionResponse) _then;

/// Create a copy of TransactionConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? transactionConfirmation = null,}) {
  return _then(_TransactionResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,transactionConfirmation: null == transactionConfirmation ? _self.transactionConfirmation : transactionConfirmation // ignore: cast_nullable_to_non_nullable
as TransactionConfirmation,
  ));
}

/// Create a copy of TransactionConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionConfirmationCopyWith<$Res> get transactionConfirmation {
  
  return $TransactionConfirmationCopyWith<$Res>(_self.transactionConfirmation, (value) {
    return _then(_self.copyWith(transactionConfirmation: value));
  });
}
}

// dart format on
