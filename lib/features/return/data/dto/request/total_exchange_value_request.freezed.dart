// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'total_exchange_value_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TotalExchangeValueRequest {

@JsonKey(name: 'products') List<ProductLineRequest> get productLine;
/// Create a copy of TotalExchangeValueRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotalExchangeValueRequestCopyWith<TotalExchangeValueRequest> get copyWith => _$TotalExchangeValueRequestCopyWithImpl<TotalExchangeValueRequest>(this as TotalExchangeValueRequest, _$identity);

  /// Serializes this TotalExchangeValueRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotalExchangeValueRequest&&const DeepCollectionEquality().equals(other.productLine, productLine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(productLine));

@override
String toString() {
  return 'TotalExchangeValueRequest(productLine: $productLine)';
}


}

/// @nodoc
abstract mixin class $TotalExchangeValueRequestCopyWith<$Res>  {
  factory $TotalExchangeValueRequestCopyWith(TotalExchangeValueRequest value, $Res Function(TotalExchangeValueRequest) _then) = _$TotalExchangeValueRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'products') List<ProductLineRequest> productLine
});




}
/// @nodoc
class _$TotalExchangeValueRequestCopyWithImpl<$Res>
    implements $TotalExchangeValueRequestCopyWith<$Res> {
  _$TotalExchangeValueRequestCopyWithImpl(this._self, this._then);

  final TotalExchangeValueRequest _self;
  final $Res Function(TotalExchangeValueRequest) _then;

/// Create a copy of TotalExchangeValueRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productLine = null,}) {
  return _then(_self.copyWith(
productLine: null == productLine ? _self.productLine : productLine // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,
  ));
}

}


/// Adds pattern-matching-related methods to [TotalExchangeValueRequest].
extension TotalExchangeValueRequestPatterns on TotalExchangeValueRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotalExchangeValueRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotalExchangeValueRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotalExchangeValueRequest value)  $default,){
final _that = this;
switch (_that) {
case _TotalExchangeValueRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotalExchangeValueRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TotalExchangeValueRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'products')  List<ProductLineRequest> productLine)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotalExchangeValueRequest() when $default != null:
return $default(_that.productLine);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'products')  List<ProductLineRequest> productLine)  $default,) {final _that = this;
switch (_that) {
case _TotalExchangeValueRequest():
return $default(_that.productLine);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'products')  List<ProductLineRequest> productLine)?  $default,) {final _that = this;
switch (_that) {
case _TotalExchangeValueRequest() when $default != null:
return $default(_that.productLine);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TotalExchangeValueRequest implements TotalExchangeValueRequest {
   _TotalExchangeValueRequest({@JsonKey(name: 'products') required final  List<ProductLineRequest> productLine}): _productLine = productLine;
  factory _TotalExchangeValueRequest.fromJson(Map<String, dynamic> json) => _$TotalExchangeValueRequestFromJson(json);

 final  List<ProductLineRequest> _productLine;
@override@JsonKey(name: 'products') List<ProductLineRequest> get productLine {
  if (_productLine is EqualUnmodifiableListView) return _productLine;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_productLine);
}


/// Create a copy of TotalExchangeValueRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotalExchangeValueRequestCopyWith<_TotalExchangeValueRequest> get copyWith => __$TotalExchangeValueRequestCopyWithImpl<_TotalExchangeValueRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotalExchangeValueRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotalExchangeValueRequest&&const DeepCollectionEquality().equals(other._productLine, _productLine));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_productLine));

@override
String toString() {
  return 'TotalExchangeValueRequest(productLine: $productLine)';
}


}

/// @nodoc
abstract mixin class _$TotalExchangeValueRequestCopyWith<$Res> implements $TotalExchangeValueRequestCopyWith<$Res> {
  factory _$TotalExchangeValueRequestCopyWith(_TotalExchangeValueRequest value, $Res Function(_TotalExchangeValueRequest) _then) = __$TotalExchangeValueRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'products') List<ProductLineRequest> productLine
});




}
/// @nodoc
class __$TotalExchangeValueRequestCopyWithImpl<$Res>
    implements _$TotalExchangeValueRequestCopyWith<$Res> {
  __$TotalExchangeValueRequestCopyWithImpl(this._self, this._then);

  final _TotalExchangeValueRequest _self;
  final $Res Function(_TotalExchangeValueRequest) _then;

/// Create a copy of TotalExchangeValueRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productLine = null,}) {
  return _then(_TotalExchangeValueRequest(
productLine: null == productLine ? _self._productLine : productLine // ignore: cast_nullable_to_non_nullable
as List<ProductLineRequest>,
  ));
}


}

// dart format on
