// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_line_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnLineItem {

@JsonKey(name: "line_item_id") String get lineItemId;@JsonKey(name: "returned_quantity") int get quantity;
/// Create a copy of ReturnLineItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnLineItemCopyWith<ReturnLineItem> get copyWith => _$ReturnLineItemCopyWithImpl<ReturnLineItem>(this as ReturnLineItem, _$identity);

  /// Serializes this ReturnLineItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnLineItem&&(identical(other.lineItemId, lineItemId) || other.lineItemId == lineItemId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineItemId,quantity);

@override
String toString() {
  return 'ReturnLineItem(lineItemId: $lineItemId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class $ReturnLineItemCopyWith<$Res>  {
  factory $ReturnLineItemCopyWith(ReturnLineItem value, $Res Function(ReturnLineItem) _then) = _$ReturnLineItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "line_item_id") String lineItemId,@JsonKey(name: "returned_quantity") int quantity
});




}
/// @nodoc
class _$ReturnLineItemCopyWithImpl<$Res>
    implements $ReturnLineItemCopyWith<$Res> {
  _$ReturnLineItemCopyWithImpl(this._self, this._then);

  final ReturnLineItem _self;
  final $Res Function(ReturnLineItem) _then;

/// Create a copy of ReturnLineItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lineItemId = null,Object? quantity = null,}) {
  return _then(_self.copyWith(
lineItemId: null == lineItemId ? _self.lineItemId : lineItemId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnLineItem].
extension ReturnLineItemPatterns on ReturnLineItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnLineItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnLineItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnLineItem value)  $default,){
final _that = this;
switch (_that) {
case _ReturnLineItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnLineItem value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnLineItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "line_item_id")  String lineItemId, @JsonKey(name: "returned_quantity")  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnLineItem() when $default != null:
return $default(_that.lineItemId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "line_item_id")  String lineItemId, @JsonKey(name: "returned_quantity")  int quantity)  $default,) {final _that = this;
switch (_that) {
case _ReturnLineItem():
return $default(_that.lineItemId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "line_item_id")  String lineItemId, @JsonKey(name: "returned_quantity")  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _ReturnLineItem() when $default != null:
return $default(_that.lineItemId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ReturnLineItem implements ReturnLineItem {
   _ReturnLineItem({@JsonKey(name: "line_item_id") required this.lineItemId, @JsonKey(name: "returned_quantity") required this.quantity});
  factory _ReturnLineItem.fromJson(Map<String, dynamic> json) => _$ReturnLineItemFromJson(json);

@override@JsonKey(name: "line_item_id") final  String lineItemId;
@override@JsonKey(name: "returned_quantity") final  int quantity;

/// Create a copy of ReturnLineItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnLineItemCopyWith<_ReturnLineItem> get copyWith => __$ReturnLineItemCopyWithImpl<_ReturnLineItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnLineItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnLineItem&&(identical(other.lineItemId, lineItemId) || other.lineItemId == lineItemId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lineItemId,quantity);

@override
String toString() {
  return 'ReturnLineItem(lineItemId: $lineItemId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ReturnLineItemCopyWith<$Res> implements $ReturnLineItemCopyWith<$Res> {
  factory _$ReturnLineItemCopyWith(_ReturnLineItem value, $Res Function(_ReturnLineItem) _then) = __$ReturnLineItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "line_item_id") String lineItemId,@JsonKey(name: "returned_quantity") int quantity
});




}
/// @nodoc
class __$ReturnLineItemCopyWithImpl<$Res>
    implements _$ReturnLineItemCopyWith<$Res> {
  __$ReturnLineItemCopyWithImpl(this._self, this._then);

  final _ReturnLineItem _self;
  final $Res Function(_ReturnLineItem) _then;

/// Create a copy of ReturnLineItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lineItemId = null,Object? quantity = null,}) {
  return _then(_ReturnLineItem(
lineItemId: null == lineItemId ? _self.lineItemId : lineItemId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
