// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'total_exchanged_value_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TotalExchangedValueResponse {

 String get message;@JsonKey(name: 'data') TotalValueExchangeLineItem get totalReturnedValue;
/// Create a copy of TotalExchangedValueResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotalExchangedValueResponseCopyWith<TotalExchangedValueResponse> get copyWith => _$TotalExchangedValueResponseCopyWithImpl<TotalExchangedValueResponse>(this as TotalExchangedValueResponse, _$identity);

  /// Serializes this TotalExchangedValueResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotalExchangedValueResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,totalReturnedValue);

@override
String toString() {
  return 'TotalExchangedValueResponse(message: $message, totalReturnedValue: $totalReturnedValue)';
}


}

/// @nodoc
abstract mixin class $TotalExchangedValueResponseCopyWith<$Res>  {
  factory $TotalExchangedValueResponseCopyWith(TotalExchangedValueResponse value, $Res Function(TotalExchangedValueResponse) _then) = _$TotalExchangedValueResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') TotalValueExchangeLineItem totalReturnedValue
});


$TotalValueExchangeLineItemCopyWith<$Res> get totalReturnedValue;

}
/// @nodoc
class _$TotalExchangedValueResponseCopyWithImpl<$Res>
    implements $TotalExchangedValueResponseCopyWith<$Res> {
  _$TotalExchangedValueResponseCopyWithImpl(this._self, this._then);

  final TotalExchangedValueResponse _self;
  final $Res Function(TotalExchangedValueResponse) _then;

/// Create a copy of TotalExchangedValueResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? totalReturnedValue = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as TotalValueExchangeLineItem,
  ));
}
/// Create a copy of TotalExchangedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalValueExchangeLineItemCopyWith<$Res> get totalReturnedValue {
  
  return $TotalValueExchangeLineItemCopyWith<$Res>(_self.totalReturnedValue, (value) {
    return _then(_self.copyWith(totalReturnedValue: value));
  });
}
}


/// Adds pattern-matching-related methods to [TotalExchangedValueResponse].
extension TotalExchangedValueResponsePatterns on TotalExchangedValueResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotalExchangedValueResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotalExchangedValueResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotalExchangedValueResponse value)  $default,){
final _that = this;
switch (_that) {
case _TotalExchangedValueResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotalExchangedValueResponse value)?  $default,){
final _that = this;
switch (_that) {
case _TotalExchangedValueResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  TotalValueExchangeLineItem totalReturnedValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotalExchangedValueResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  TotalValueExchangeLineItem totalReturnedValue)  $default,) {final _that = this;
switch (_that) {
case _TotalExchangedValueResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  TotalValueExchangeLineItem totalReturnedValue)?  $default,) {final _that = this;
switch (_that) {
case _TotalExchangedValueResponse() when $default != null:
return $default(_that.message,_that.totalReturnedValue);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TotalExchangedValueResponse implements TotalExchangedValueResponse {
   _TotalExchangedValueResponse({required this.message, @JsonKey(name: 'data') required this.totalReturnedValue});
  factory _TotalExchangedValueResponse.fromJson(Map<String, dynamic> json) => _$TotalExchangedValueResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: 'data') final  TotalValueExchangeLineItem totalReturnedValue;

/// Create a copy of TotalExchangedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotalExchangedValueResponseCopyWith<_TotalExchangedValueResponse> get copyWith => __$TotalExchangedValueResponseCopyWithImpl<_TotalExchangedValueResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotalExchangedValueResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotalExchangedValueResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.totalReturnedValue, totalReturnedValue) || other.totalReturnedValue == totalReturnedValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,totalReturnedValue);

@override
String toString() {
  return 'TotalExchangedValueResponse(message: $message, totalReturnedValue: $totalReturnedValue)';
}


}

/// @nodoc
abstract mixin class _$TotalExchangedValueResponseCopyWith<$Res> implements $TotalExchangedValueResponseCopyWith<$Res> {
  factory _$TotalExchangedValueResponseCopyWith(_TotalExchangedValueResponse value, $Res Function(_TotalExchangedValueResponse) _then) = __$TotalExchangedValueResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') TotalValueExchangeLineItem totalReturnedValue
});


@override $TotalValueExchangeLineItemCopyWith<$Res> get totalReturnedValue;

}
/// @nodoc
class __$TotalExchangedValueResponseCopyWithImpl<$Res>
    implements _$TotalExchangedValueResponseCopyWith<$Res> {
  __$TotalExchangedValueResponseCopyWithImpl(this._self, this._then);

  final _TotalExchangedValueResponse _self;
  final $Res Function(_TotalExchangedValueResponse) _then;

/// Create a copy of TotalExchangedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? totalReturnedValue = null,}) {
  return _then(_TotalExchangedValueResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,totalReturnedValue: null == totalReturnedValue ? _self.totalReturnedValue : totalReturnedValue // ignore: cast_nullable_to_non_nullable
as TotalValueExchangeLineItem,
  ));
}

/// Create a copy of TotalExchangedValueResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TotalValueExchangeLineItemCopyWith<$Res> get totalReturnedValue {
  
  return $TotalValueExchangeLineItemCopyWith<$Res>(_self.totalReturnedValue, (value) {
    return _then(_self.copyWith(totalReturnedValue: value));
  });
}
}

// dart format on
