// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnResponse {

 String get message;@JsonKey(name: 'data') List<Return> get returns;
/// Create a copy of ReturnResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnResponseCopyWith<ReturnResponse> get copyWith => _$ReturnResponseCopyWithImpl<ReturnResponse>(this as ReturnResponse, _$identity);

  /// Serializes this ReturnResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnResponse&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.returns, returns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(returns));

@override
String toString() {
  return 'ReturnResponse(message: $message, returns: $returns)';
}


}

/// @nodoc
abstract mixin class $ReturnResponseCopyWith<$Res>  {
  factory $ReturnResponseCopyWith(ReturnResponse value, $Res Function(ReturnResponse) _then) = _$ReturnResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') List<Return> returns
});




}
/// @nodoc
class _$ReturnResponseCopyWithImpl<$Res>
    implements $ReturnResponseCopyWith<$Res> {
  _$ReturnResponseCopyWithImpl(this._self, this._then);

  final ReturnResponse _self;
  final $Res Function(ReturnResponse) _then;

/// Create a copy of ReturnResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? returns = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,returns: null == returns ? _self.returns : returns // ignore: cast_nullable_to_non_nullable
as List<Return>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnResponse].
extension ReturnResponsePatterns on ReturnResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnResponse value)  $default,){
final _that = this;
switch (_that) {
case _ReturnResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  List<Return> returns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnResponse() when $default != null:
return $default(_that.message,_that.returns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  List<Return> returns)  $default,) {final _that = this;
switch (_that) {
case _ReturnResponse():
return $default(_that.message,_that.returns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  List<Return> returns)?  $default,) {final _that = this;
switch (_that) {
case _ReturnResponse() when $default != null:
return $default(_that.message,_that.returns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnResponse implements ReturnResponse {
   _ReturnResponse({required this.message, @JsonKey(name: 'data') required final  List<Return> returns}): _returns = returns;
  factory _ReturnResponse.fromJson(Map<String, dynamic> json) => _$ReturnResponseFromJson(json);

@override final  String message;
 final  List<Return> _returns;
@override@JsonKey(name: 'data') List<Return> get returns {
  if (_returns is EqualUnmodifiableListView) return _returns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_returns);
}


/// Create a copy of ReturnResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnResponseCopyWith<_ReturnResponse> get copyWith => __$ReturnResponseCopyWithImpl<_ReturnResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnResponse&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._returns, _returns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_returns));

@override
String toString() {
  return 'ReturnResponse(message: $message, returns: $returns)';
}


}

/// @nodoc
abstract mixin class _$ReturnResponseCopyWith<$Res> implements $ReturnResponseCopyWith<$Res> {
  factory _$ReturnResponseCopyWith(_ReturnResponse value, $Res Function(_ReturnResponse) _then) = __$ReturnResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') List<Return> returns
});




}
/// @nodoc
class __$ReturnResponseCopyWithImpl<$Res>
    implements _$ReturnResponseCopyWith<$Res> {
  __$ReturnResponseCopyWithImpl(this._self, this._then);

  final _ReturnResponse _self;
  final $Res Function(_ReturnResponse) _then;

/// Create a copy of ReturnResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? returns = null,}) {
  return _then(_ReturnResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,returns: null == returns ? _self._returns : returns // ignore: cast_nullable_to_non_nullable
as List<Return>,
  ));
}


}

// dart format on
