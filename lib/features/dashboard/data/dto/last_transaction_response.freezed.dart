// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'last_transaction_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LastTransactionResponse {

 String get message;@JsonKey(name: "data") Reciept? get data;
/// Create a copy of LastTransactionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LastTransactionResponseCopyWith<LastTransactionResponse> get copyWith => _$LastTransactionResponseCopyWithImpl<LastTransactionResponse>(this as LastTransactionResponse, _$identity);

  /// Serializes this LastTransactionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LastTransactionResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,data);

@override
String toString() {
  return 'LastTransactionResponse(message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $LastTransactionResponseCopyWith<$Res>  {
  factory $LastTransactionResponseCopyWith(LastTransactionResponse value, $Res Function(LastTransactionResponse) _then) = _$LastTransactionResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: "data") Reciept? data
});


$RecieptCopyWith<$Res>? get data;

}
/// @nodoc
class _$LastTransactionResponseCopyWithImpl<$Res>
    implements $LastTransactionResponseCopyWith<$Res> {
  _$LastTransactionResponseCopyWithImpl(this._self, this._then);

  final LastTransactionResponse _self;
  final $Res Function(LastTransactionResponse) _then;

/// Create a copy of LastTransactionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? data = freezed,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Reciept?,
  ));
}
/// Create a copy of LastTransactionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecieptCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $RecieptCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [LastTransactionResponse].
extension LastTransactionResponsePatterns on LastTransactionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LastTransactionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LastTransactionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LastTransactionResponse value)  $default,){
final _that = this;
switch (_that) {
case _LastTransactionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LastTransactionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _LastTransactionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: "data")  Reciept? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LastTransactionResponse() when $default != null:
return $default(_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: "data")  Reciept? data)  $default,) {final _that = this;
switch (_that) {
case _LastTransactionResponse():
return $default(_that.message,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: "data")  Reciept? data)?  $default,) {final _that = this;
switch (_that) {
case _LastTransactionResponse() when $default != null:
return $default(_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LastTransactionResponse implements LastTransactionResponse {
   _LastTransactionResponse({required this.message, @JsonKey(name: "data") required this.data});
  factory _LastTransactionResponse.fromJson(Map<String, dynamic> json) => _$LastTransactionResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: "data") final  Reciept? data;

/// Create a copy of LastTransactionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LastTransactionResponseCopyWith<_LastTransactionResponse> get copyWith => __$LastTransactionResponseCopyWithImpl<_LastTransactionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LastTransactionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LastTransactionResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,data);

@override
String toString() {
  return 'LastTransactionResponse(message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$LastTransactionResponseCopyWith<$Res> implements $LastTransactionResponseCopyWith<$Res> {
  factory _$LastTransactionResponseCopyWith(_LastTransactionResponse value, $Res Function(_LastTransactionResponse) _then) = __$LastTransactionResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: "data") Reciept? data
});


@override $RecieptCopyWith<$Res>? get data;

}
/// @nodoc
class __$LastTransactionResponseCopyWithImpl<$Res>
    implements _$LastTransactionResponseCopyWith<$Res> {
  __$LastTransactionResponseCopyWithImpl(this._self, this._then);

  final _LastTransactionResponse _self;
  final $Res Function(_LastTransactionResponse) _then;

/// Create a copy of LastTransactionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? data = freezed,}) {
  return _then(_LastTransactionResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Reciept?,
  ));
}

/// Create a copy of LastTransactionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecieptCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $RecieptCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
