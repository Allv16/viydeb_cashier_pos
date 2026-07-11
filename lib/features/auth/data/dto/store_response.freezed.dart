// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoreResponse {

 String get message;@JsonKey(name: 'data') List<Store>? get stores;
/// Create a copy of StoreResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreResponseCopyWith<StoreResponse> get copyWith => _$StoreResponseCopyWithImpl<StoreResponse>(this as StoreResponse, _$identity);

  /// Serializes this StoreResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreResponse&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.stores, stores));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(stores));

@override
String toString() {
  return 'StoreResponse(message: $message, stores: $stores)';
}


}

/// @nodoc
abstract mixin class $StoreResponseCopyWith<$Res>  {
  factory $StoreResponseCopyWith(StoreResponse value, $Res Function(StoreResponse) _then) = _$StoreResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') List<Store>? stores
});




}
/// @nodoc
class _$StoreResponseCopyWithImpl<$Res>
    implements $StoreResponseCopyWith<$Res> {
  _$StoreResponseCopyWithImpl(this._self, this._then);

  final StoreResponse _self;
  final $Res Function(StoreResponse) _then;

/// Create a copy of StoreResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? stores = freezed,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,stores: freezed == stores ? _self.stores : stores // ignore: cast_nullable_to_non_nullable
as List<Store>?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoreResponse].
extension StoreResponsePatterns on StoreResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreResponse value)  $default,){
final _that = this;
switch (_that) {
case _StoreResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreResponse value)?  $default,){
final _that = this;
switch (_that) {
case _StoreResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  List<Store>? stores)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreResponse() when $default != null:
return $default(_that.message,_that.stores);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  List<Store>? stores)  $default,) {final _that = this;
switch (_that) {
case _StoreResponse():
return $default(_that.message,_that.stores);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  List<Store>? stores)?  $default,) {final _that = this;
switch (_that) {
case _StoreResponse() when $default != null:
return $default(_that.message,_that.stores);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoreResponse implements StoreResponse {
   _StoreResponse({required this.message, @JsonKey(name: 'data') final  List<Store>? stores}): _stores = stores;
  factory _StoreResponse.fromJson(Map<String, dynamic> json) => _$StoreResponseFromJson(json);

@override final  String message;
 final  List<Store>? _stores;
@override@JsonKey(name: 'data') List<Store>? get stores {
  final value = _stores;
  if (value == null) return null;
  if (_stores is EqualUnmodifiableListView) return _stores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of StoreResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreResponseCopyWith<_StoreResponse> get copyWith => __$StoreResponseCopyWithImpl<_StoreResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoreResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreResponse&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._stores, _stores));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_stores));

@override
String toString() {
  return 'StoreResponse(message: $message, stores: $stores)';
}


}

/// @nodoc
abstract mixin class _$StoreResponseCopyWith<$Res> implements $StoreResponseCopyWith<$Res> {
  factory _$StoreResponseCopyWith(_StoreResponse value, $Res Function(_StoreResponse) _then) = __$StoreResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') List<Store>? stores
});




}
/// @nodoc
class __$StoreResponseCopyWithImpl<$Res>
    implements _$StoreResponseCopyWith<$Res> {
  __$StoreResponseCopyWithImpl(this._self, this._then);

  final _StoreResponse _self;
  final $Res Function(_StoreResponse) _then;

/// Create a copy of StoreResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? stores = freezed,}) {
  return _then(_StoreResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,stores: freezed == stores ? _self._stores : stores // ignore: cast_nullable_to_non_nullable
as List<Store>?,
  ));
}


}

// dart format on
