// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_confirmation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnConfirmationResponse {

 String get message;@JsonKey(name: 'data') ReturnConfirmation get returnConfirmation;
/// Create a copy of ReturnConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnConfirmationResponseCopyWith<ReturnConfirmationResponse> get copyWith => _$ReturnConfirmationResponseCopyWithImpl<ReturnConfirmationResponse>(this as ReturnConfirmationResponse, _$identity);

  /// Serializes this ReturnConfirmationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnConfirmationResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.returnConfirmation, returnConfirmation) || other.returnConfirmation == returnConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,returnConfirmation);

@override
String toString() {
  return 'ReturnConfirmationResponse(message: $message, returnConfirmation: $returnConfirmation)';
}


}

/// @nodoc
abstract mixin class $ReturnConfirmationResponseCopyWith<$Res>  {
  factory $ReturnConfirmationResponseCopyWith(ReturnConfirmationResponse value, $Res Function(ReturnConfirmationResponse) _then) = _$ReturnConfirmationResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') ReturnConfirmation returnConfirmation
});


$ReturnConfirmationCopyWith<$Res> get returnConfirmation;

}
/// @nodoc
class _$ReturnConfirmationResponseCopyWithImpl<$Res>
    implements $ReturnConfirmationResponseCopyWith<$Res> {
  _$ReturnConfirmationResponseCopyWithImpl(this._self, this._then);

  final ReturnConfirmationResponse _self;
  final $Res Function(ReturnConfirmationResponse) _then;

/// Create a copy of ReturnConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? returnConfirmation = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,returnConfirmation: null == returnConfirmation ? _self.returnConfirmation : returnConfirmation // ignore: cast_nullable_to_non_nullable
as ReturnConfirmation,
  ));
}
/// Create a copy of ReturnConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnConfirmationCopyWith<$Res> get returnConfirmation {
  
  return $ReturnConfirmationCopyWith<$Res>(_self.returnConfirmation, (value) {
    return _then(_self.copyWith(returnConfirmation: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReturnConfirmationResponse].
extension ReturnConfirmationResponsePatterns on ReturnConfirmationResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnConfirmationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnConfirmationResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnConfirmationResponse value)  $default,){
final _that = this;
switch (_that) {
case _ReturnConfirmationResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnConfirmationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnConfirmationResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  ReturnConfirmation returnConfirmation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnConfirmationResponse() when $default != null:
return $default(_that.message,_that.returnConfirmation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  ReturnConfirmation returnConfirmation)  $default,) {final _that = this;
switch (_that) {
case _ReturnConfirmationResponse():
return $default(_that.message,_that.returnConfirmation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  ReturnConfirmation returnConfirmation)?  $default,) {final _that = this;
switch (_that) {
case _ReturnConfirmationResponse() when $default != null:
return $default(_that.message,_that.returnConfirmation);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ReturnConfirmationResponse implements ReturnConfirmationResponse {
  const _ReturnConfirmationResponse({this.message = '', @JsonKey(name: 'data') required this.returnConfirmation});
  factory _ReturnConfirmationResponse.fromJson(Map<String, dynamic> json) => _$ReturnConfirmationResponseFromJson(json);

@override@JsonKey() final  String message;
@override@JsonKey(name: 'data') final  ReturnConfirmation returnConfirmation;

/// Create a copy of ReturnConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnConfirmationResponseCopyWith<_ReturnConfirmationResponse> get copyWith => __$ReturnConfirmationResponseCopyWithImpl<_ReturnConfirmationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnConfirmationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnConfirmationResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.returnConfirmation, returnConfirmation) || other.returnConfirmation == returnConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,returnConfirmation);

@override
String toString() {
  return 'ReturnConfirmationResponse(message: $message, returnConfirmation: $returnConfirmation)';
}


}

/// @nodoc
abstract mixin class _$ReturnConfirmationResponseCopyWith<$Res> implements $ReturnConfirmationResponseCopyWith<$Res> {
  factory _$ReturnConfirmationResponseCopyWith(_ReturnConfirmationResponse value, $Res Function(_ReturnConfirmationResponse) _then) = __$ReturnConfirmationResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') ReturnConfirmation returnConfirmation
});


@override $ReturnConfirmationCopyWith<$Res> get returnConfirmation;

}
/// @nodoc
class __$ReturnConfirmationResponseCopyWithImpl<$Res>
    implements _$ReturnConfirmationResponseCopyWith<$Res> {
  __$ReturnConfirmationResponseCopyWithImpl(this._self, this._then);

  final _ReturnConfirmationResponse _self;
  final $Res Function(_ReturnConfirmationResponse) _then;

/// Create a copy of ReturnConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? returnConfirmation = null,}) {
  return _then(_ReturnConfirmationResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,returnConfirmation: null == returnConfirmation ? _self.returnConfirmation : returnConfirmation // ignore: cast_nullable_to_non_nullable
as ReturnConfirmation,
  ));
}

/// Create a copy of ReturnConfirmationResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReturnConfirmationCopyWith<$Res> get returnConfirmation {
  
  return $ReturnConfirmationCopyWith<$Res>(_self.returnConfirmation, (value) {
    return _then(_self.copyWith(returnConfirmation: value));
  });
}
}

// dart format on
