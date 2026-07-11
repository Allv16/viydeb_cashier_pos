// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'total_returned_value_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TotalReturnedValueRequest {

@JsonKey(name: 'returned_line_items') List<ReturnLineItem> get returnLineItems;
/// Create a copy of TotalReturnedValueRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotalReturnedValueRequestCopyWith<TotalReturnedValueRequest> get copyWith => _$TotalReturnedValueRequestCopyWithImpl<TotalReturnedValueRequest>(this as TotalReturnedValueRequest, _$identity);

  /// Serializes this TotalReturnedValueRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotalReturnedValueRequest&&const DeepCollectionEquality().equals(other.returnLineItems, returnLineItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(returnLineItems));

@override
String toString() {
  return 'TotalReturnedValueRequest(returnLineItems: $returnLineItems)';
}


}

/// @nodoc
abstract mixin class $TotalReturnedValueRequestCopyWith<$Res>  {
  factory $TotalReturnedValueRequestCopyWith(TotalReturnedValueRequest value, $Res Function(TotalReturnedValueRequest) _then) = _$TotalReturnedValueRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'returned_line_items') List<ReturnLineItem> returnLineItems
});




}
/// @nodoc
class _$TotalReturnedValueRequestCopyWithImpl<$Res>
    implements $TotalReturnedValueRequestCopyWith<$Res> {
  _$TotalReturnedValueRequestCopyWithImpl(this._self, this._then);

  final TotalReturnedValueRequest _self;
  final $Res Function(TotalReturnedValueRequest) _then;

/// Create a copy of TotalReturnedValueRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? returnLineItems = null,}) {
  return _then(_self.copyWith(
returnLineItems: null == returnLineItems ? _self.returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [TotalReturnedValueRequest].
extension TotalReturnedValueRequestPatterns on TotalReturnedValueRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotalReturnedValueRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotalReturnedValueRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotalReturnedValueRequest value)  $default,){
final _that = this;
switch (_that) {
case _TotalReturnedValueRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotalReturnedValueRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TotalReturnedValueRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'returned_line_items')  List<ReturnLineItem> returnLineItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotalReturnedValueRequest() when $default != null:
return $default(_that.returnLineItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'returned_line_items')  List<ReturnLineItem> returnLineItems)  $default,) {final _that = this;
switch (_that) {
case _TotalReturnedValueRequest():
return $default(_that.returnLineItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'returned_line_items')  List<ReturnLineItem> returnLineItems)?  $default,) {final _that = this;
switch (_that) {
case _TotalReturnedValueRequest() when $default != null:
return $default(_that.returnLineItems);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TotalReturnedValueRequest implements TotalReturnedValueRequest {
   _TotalReturnedValueRequest({@JsonKey(name: 'returned_line_items') required final  List<ReturnLineItem> returnLineItems}): _returnLineItems = returnLineItems;
  factory _TotalReturnedValueRequest.fromJson(Map<String, dynamic> json) => _$TotalReturnedValueRequestFromJson(json);

 final  List<ReturnLineItem> _returnLineItems;
@override@JsonKey(name: 'returned_line_items') List<ReturnLineItem> get returnLineItems {
  if (_returnLineItems is EqualUnmodifiableListView) return _returnLineItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_returnLineItems);
}


/// Create a copy of TotalReturnedValueRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotalReturnedValueRequestCopyWith<_TotalReturnedValueRequest> get copyWith => __$TotalReturnedValueRequestCopyWithImpl<_TotalReturnedValueRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotalReturnedValueRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotalReturnedValueRequest&&const DeepCollectionEquality().equals(other._returnLineItems, _returnLineItems));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_returnLineItems));

@override
String toString() {
  return 'TotalReturnedValueRequest(returnLineItems: $returnLineItems)';
}


}

/// @nodoc
abstract mixin class _$TotalReturnedValueRequestCopyWith<$Res> implements $TotalReturnedValueRequestCopyWith<$Res> {
  factory _$TotalReturnedValueRequestCopyWith(_TotalReturnedValueRequest value, $Res Function(_TotalReturnedValueRequest) _then) = __$TotalReturnedValueRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'returned_line_items') List<ReturnLineItem> returnLineItems
});




}
/// @nodoc
class __$TotalReturnedValueRequestCopyWithImpl<$Res>
    implements _$TotalReturnedValueRequestCopyWith<$Res> {
  __$TotalReturnedValueRequestCopyWithImpl(this._self, this._then);

  final _TotalReturnedValueRequest _self;
  final $Res Function(_TotalReturnedValueRequest) _then;

/// Create a copy of TotalReturnedValueRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? returnLineItems = null,}) {
  return _then(_TotalReturnedValueRequest(
returnLineItems: null == returnLineItems ? _self._returnLineItems : returnLineItems // ignore: cast_nullable_to_non_nullable
as List<ReturnLineItem>,
  ));
}


}

// dart format on
