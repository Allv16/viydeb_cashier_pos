// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'total_returned_value_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TotalReturnedValueResponse {

 String get message;@JsonKey(name: 'data') TotalValueReturnLineItems get totalReturnedValue;
/// Create a copy of TotalReturnedValueResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotalReturnedValueResponseCopyWith<TotalReturnedValueResponse> get copyWith => _$TotalReturnedValueResponseCopyWithImpl<TotalReturnedValueResponse>(this as TotalReturnedValueResponse, _$identity);

  /// Serializes this TotalReturnedValueResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotalReturnedValueResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,totalReturnedValue);

@override
String toString() {
  return 'TotalReturnedValueResponse(message: $message, totalReturnedValue: $totalReturnedValue)';
}


}

/// @nodoc
abstract mixin class $TotalReturnedValueResponseCopyWith<$Res>  {
  factory $TotalReturnedValueResponseCopyWith(TotalReturnedValueResponse value, $Res Function(TotalReturnedValueResponse) _then) = _$TotalReturnedValueResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') TotalValueReturnLineItems totalReturnedValue
});


$TotalValueReturnLineItemsCopyWith<$Res> get totalReturnedValue;

}
/// @nodoc
class _$TotalReturnedValueResponseCopyWithImpl<$Res>
    implements $TotalReturnedValueResponseCopyWith<$Res> {
  _$TotalReturnedValueResponseCopyWithImpl(this._self, this._then);

  final TotalReturnedValueResponse _self;
  final $Res Function(TotalReturnedValueResponse) _then;

/// Create a copy of TotalReturnedValueResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? totalReturnedValue = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as TotalValueReturnLineItems,
  ));
}
/// Create a copy of TotalReturnedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalValueReturnLineItemsCopyWith<$Res> get totalReturnedValue {
  
  return $TotalValueReturnLineItemsCopyWith<$Res>(_self.totalReturnedValue, (value) {
    return _then(_self.copyWith(totalReturnedValue: value));
  });
}
}


/// Adds pattern-matching-related methods to [TotalReturnedValueResponse].
extension TotalReturnedValueResponsePatterns on TotalReturnedValueResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotalReturnedValueResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotalReturnedValueResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotalReturnedValueResponse value)  $default,){
final _that = this;
switch (_that) {
case _TotalReturnedValueResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotalReturnedValueResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TotalReturnedValueResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  TotalValueReturnLineItems totalReturnedValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotalReturnedValueResponse() when $default != null:
return $default(_that.message,_that.totalReturnedValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  TotalValueReturnLineItems totalReturnedValue)  $default,) {final _that = this;
switch (_that) {
case _TotalReturnedValueResponse():
return $default(_that.message,_that.totalReturnedValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  TotalValueReturnLineItems totalReturnedValue)?  $default,) {final _that = this;
switch (_that) {
case _TotalReturnedValueResponse() when $default != null:
return $default(_that.message,_that.totalReturnedValue);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TotalReturnedValueResponse implements TotalReturnedValueResponse {
   _TotalReturnedValueResponse({required this.message, @JsonKey(name: 'data') required this.totalReturnedValue});
  factory _TotalReturnedValueResponse.fromJson(Map<String, dynamic> json) => _$TotalReturnedValueResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: 'data') final  TotalValueReturnLineItems totalReturnedValue;

/// Create a copy of TotalReturnedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotalReturnedValueResponseCopyWith<_TotalReturnedValueResponse> get copyWith => __$TotalReturnedValueResponseCopyWithImpl<_TotalReturnedValueResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotalReturnedValueResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotalReturnedValueResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,totalReturnedValue);

@override
String toString() {
  return 'TotalReturnedValueResponse(message: $message, totalReturnedValue: $totalReturnedValue)';
}


}

/// @nodoc
abstract mixin class _$TotalReturnedValueResponseCopyWith<$Res> implements $TotalReturnedValueResponseCopyWith<$Res> {
  factory _$TotalReturnedValueResponseCopyWith(_TotalReturnedValueResponse value, $Res Function(_TotalReturnedValueResponse) _then) = __$TotalReturnedValueResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') TotalValueReturnLineItems totalReturnedValue
});


@override $TotalValueReturnLineItemsCopyWith<$Res> get totalReturnedValue;

}
/// @nodoc
class __$TotalReturnedValueResponseCopyWithImpl<$Res>
    implements _$TotalReturnedValueResponseCopyWith<$Res> {
  __$TotalReturnedValueResponseCopyWithImpl(this._self, this._then);

  final _TotalReturnedValueResponse _self;
  final $Res Function(_TotalReturnedValueResponse) _then;

/// Create a copy of TotalReturnedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? totalReturnedValue = null,}) {
  return _then(_TotalReturnedValueResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as TotalValueReturnLineItems,
  ));
}

/// Create a copy of TotalReturnedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalValueReturnLineItemsCopyWith<$Res> get totalReturnedValue {
  
  return $TotalValueReturnLineItemsCopyWith<$Res>(_self.totalReturnedValue, (value) {
    return _then(_self.copyWith(totalReturnedValue: value));
  });
}
}

// dart format on
