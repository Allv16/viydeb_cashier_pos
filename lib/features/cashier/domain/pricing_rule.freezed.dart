// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pricing_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PricingRule {

@JsonKey(name: 'current_price') double get currentPrice;@JsonKey(name: 'minimum_quantity') int get minimumQuantity;
/// Create a copy of PricingRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PricingRuleCopyWith<PricingRule> get copyWith => _$PricingRuleCopyWithImpl<PricingRule>(this as PricingRule, _$identity);

  /// Serializes this PricingRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PricingRule&&(identical(other.currentPrice, currentPrice) || other.currentPrice == currentPrice)&&(identical(other.minimumQuantity, minimumQuantity) || other.minimumQuantity == minimumQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPrice,minimumQuantity);

@override
String toString() {
  return 'PricingRule(currentPrice: $currentPrice, minimumQuantity: $minimumQuantity)';
}


}

/// @nodoc
abstract mixin class $PricingRuleCopyWith<$Res>  {
  factory $PricingRuleCopyWith(PricingRule value, $Res Function(PricingRule) _then) = _$PricingRuleCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_price') double currentPrice,@JsonKey(name: 'minimum_quantity') int minimumQuantity
});




}
/// @nodoc
class _$PricingRuleCopyWithImpl<$Res>
    implements $PricingRuleCopyWith<$Res> {
  _$PricingRuleCopyWithImpl(this._self, this._then);

  final PricingRule _self;
  final $Res Function(PricingRule) _then;

/// Create a copy of PricingRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPrice = null,Object? minimumQuantity = null,}) {
  return _then(_self.copyWith(
currentPrice: null == currentPrice ? _self.currentPrice : currentPrice // ignore: cast_nullable_to_non_nullable
as double,minimumQuantity: null == minimumQuantity ? _self.minimumQuantity : minimumQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PricingRule].
extension PricingRulePatterns on PricingRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PricingRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PricingRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PricingRule value)  $default,){
final _that = this;
switch (_that) {
case _PricingRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PricingRule value)?  $default,){
final _that = this;
switch (_that) {
case _PricingRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_price')  double currentPrice, @JsonKey(name: 'minimum_quantity')  int minimumQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PricingRule() when $default != null:
return $default(_that.currentPrice,_that.minimumQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_price')  double currentPrice, @JsonKey(name: 'minimum_quantity')  int minimumQuantity)  $default,) {final _that = this;
switch (_that) {
case _PricingRule():
return $default(_that.currentPrice,_that.minimumQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_price')  double currentPrice, @JsonKey(name: 'minimum_quantity')  int minimumQuantity)?  $default,) {final _that = this;
switch (_that) {
case _PricingRule() when $default != null:
return $default(_that.currentPrice,_that.minimumQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PricingRule implements PricingRule {
   _PricingRule({@JsonKey(name: 'current_price') required this.currentPrice, @JsonKey(name: 'minimum_quantity') required this.minimumQuantity});
  factory _PricingRule.fromJson(Map<String, dynamic> json) => _$PricingRuleFromJson(json);

@override@JsonKey(name: 'current_price') final  double currentPrice;
@override@JsonKey(name: 'minimum_quantity') final  int minimumQuantity;

/// Create a copy of PricingRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PricingRuleCopyWith<_PricingRule> get copyWith => __$PricingRuleCopyWithImpl<_PricingRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PricingRuleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PricingRule&&(identical(other.currentPrice, currentPrice) || other.currentPrice == currentPrice)&&(identical(other.minimumQuantity, minimumQuantity) || other.minimumQuantity == minimumQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentPrice,minimumQuantity);

@override
String toString() {
  return 'PricingRule(currentPrice: $currentPrice, minimumQuantity: $minimumQuantity)';
}


}

/// @nodoc
abstract mixin class _$PricingRuleCopyWith<$Res> implements $PricingRuleCopyWith<$Res> {
  factory _$PricingRuleCopyWith(_PricingRule value, $Res Function(_PricingRule) _then) = __$PricingRuleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_price') double currentPrice,@JsonKey(name: 'minimum_quantity') int minimumQuantity
});




}
/// @nodoc
class __$PricingRuleCopyWithImpl<$Res>
    implements _$PricingRuleCopyWith<$Res> {
  __$PricingRuleCopyWithImpl(this._self, this._then);

  final _PricingRule _self;
  final $Res Function(_PricingRule) _then;

/// Create a copy of PricingRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPrice = null,Object? minimumQuantity = null,}) {
  return _then(_PricingRule(
currentPrice: null == currentPrice ? _self.currentPrice : currentPrice // ignore: cast_nullable_to_non_nullable
as double,minimumQuantity: null == minimumQuantity ? _self.minimumQuantity : minimumQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
