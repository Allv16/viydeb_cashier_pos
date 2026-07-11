// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'total_value_exchange_line_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TotalValueExchangeLineItem {

@JsonKey(name: "total_exchange_value") double get totalExchangeValue;
/// Create a copy of TotalValueExchangeLineItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TotalValueExchangeLineItemCopyWith<TotalValueExchangeLineItem> get copyWith => _$TotalValueExchangeLineItemCopyWithImpl<TotalValueExchangeLineItem>(this as TotalValueExchangeLineItem, _$identity);

  /// Serializes this TotalValueExchangeLineItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TotalValueExchangeLineItem&&(identical(other.totalExchangeValue, totalExchangeValue) || other.totalExchangeValue == totalExchangeValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalExchangeValue);

@override
String toString() {
  return 'TotalValueExchangeLineItem(totalExchangeValue: $totalExchangeValue)';
}


}

/// @nodoc
abstract mixin class $TotalValueExchangeLineItemCopyWith<$Res>  {
  factory $TotalValueExchangeLineItemCopyWith(TotalValueExchangeLineItem value, $Res Function(TotalValueExchangeLineItem) _then) = _$TotalValueExchangeLineItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "total_exchange_value") double totalExchangeValue
});




}
/// @nodoc
class _$TotalValueExchangeLineItemCopyWithImpl<$Res>
    implements $TotalValueExchangeLineItemCopyWith<$Res> {
  _$TotalValueExchangeLineItemCopyWithImpl(this._self, this._then);

  final TotalValueExchangeLineItem _self;
  final $Res Function(TotalValueExchangeLineItem) _then;

/// Create a copy of TotalValueExchangeLineItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalExchangeValue = null,}) {
  return _then(_self.copyWith(
totalExchangeValue: null == totalExchangeValue ? _self.totalExchangeValue : totalExchangeValue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TotalValueExchangeLineItem].
extension TotalValueExchangeLineItemPatterns on TotalValueExchangeLineItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TotalValueExchangeLineItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TotalValueExchangeLineItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TotalValueExchangeLineItem value)  $default,){
final _that = this;
switch (_that) {
case _TotalValueExchangeLineItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TotalValueExchangeLineItem value)?  $default,){
final _that = this;
switch (_that) {
case _TotalValueExchangeLineItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "total_exchange_value")  double totalExchangeValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TotalValueExchangeLineItem() when $default != null:
return $default(_that.totalExchangeValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "total_exchange_value")  double totalExchangeValue)  $default,) {final _that = this;
switch (_that) {
case _TotalValueExchangeLineItem():
return $default(_that.totalExchangeValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "total_exchange_value")  double totalExchangeValue)?  $default,) {final _that = this;
switch (_that) {
case _TotalValueExchangeLineItem() when $default != null:
return $default(_that.totalExchangeValue);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TotalValueExchangeLineItem implements TotalValueExchangeLineItem {
   _TotalValueExchangeLineItem({@JsonKey(name: "total_exchange_value") required this.totalExchangeValue});
  factory _TotalValueExchangeLineItem.fromJson(Map<String, dynamic> json) => _$TotalValueExchangeLineItemFromJson(json);

@override@JsonKey(name: "total_exchange_value") final  double totalExchangeValue;

/// Create a copy of TotalValueExchangeLineItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TotalValueExchangeLineItemCopyWith<_TotalValueExchangeLineItem> get copyWith => __$TotalValueExchangeLineItemCopyWithImpl<_TotalValueExchangeLineItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TotalValueExchangeLineItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TotalValueExchangeLineItem&&(identical(other.totalExchangeValue, totalExchangeValue) || other.totalExchangeValue == totalExchangeValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalExchangeValue);

@override
String toString() {
  return 'TotalValueExchangeLineItem(totalExchangeValue: $totalExchangeValue)';
}


}

/// @nodoc
abstract mixin class _$TotalValueExchangeLineItemCopyWith<$Res> implements $TotalValueExchangeLineItemCopyWith<$Res> {
  factory _$TotalValueExchangeLineItemCopyWith(_TotalValueExchangeLineItem value, $Res Function(_TotalValueExchangeLineItem) _then) = __$TotalValueExchangeLineItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "total_exchange_value") double totalExchangeValue
});




}
/// @nodoc
class __$TotalValueExchangeLineItemCopyWithImpl<$Res>
    implements _$TotalValueExchangeLineItemCopyWith<$Res> {
  __$TotalValueExchangeLineItemCopyWithImpl(this._self, this._then);

  final _TotalValueExchangeLineItem _self;
  final $Res Function(_TotalValueExchangeLineItem) _then;

/// Create a copy of TotalValueExchangeLineItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalExchangeValue = null,}) {
  return _then(_TotalValueExchangeLineItem(
totalExchangeValue: null == totalExchangeValue ? _self.totalExchangeValue : totalExchangeValue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
