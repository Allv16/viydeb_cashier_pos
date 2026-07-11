// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_confirmation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionConfirmation {

@JsonKey(name: 'typed_discount') double get typedDiscount;@JsonKey(name: 'rounding') double get rounding;@JsonKey(name: 'total_amount') double get totalAmount;@JsonKey(name: 'total_price') double get totalPrice;@JsonKey(name: 'line_items') List<ProductLine> get lineItems;@JsonKey(name: 'member') Member? get member;
/// Create a copy of TransactionConfirmation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionConfirmationCopyWith<TransactionConfirmation> get copyWith => _$TransactionConfirmationCopyWithImpl<TransactionConfirmation>(this as TransactionConfirmation, _$identity);

  /// Serializes this TransactionConfirmation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionConfirmation&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.rounding, rounding) || other.rounding == rounding)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&const DeepCollectionEquality().equals(other.lineItems, lineItems)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,typedDiscount,rounding,totalAmount,totalPrice,const DeepCollectionEquality().hash(lineItems),member);

@override
String toString() {
  return 'TransactionConfirmation(typedDiscount: $typedDiscount, rounding: $rounding, totalAmount: $totalAmount, totalPrice: $totalPrice, lineItems: $lineItems, member: $member)';
}


}

/// @nodoc
abstract mixin class $TransactionConfirmationCopyWith<$Res>  {
  factory $TransactionConfirmationCopyWith(TransactionConfirmation value, $Res Function(TransactionConfirmation) _then) = _$TransactionConfirmationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'rounding') double rounding,@JsonKey(name: 'total_amount') double totalAmount,@JsonKey(name: 'total_price') double totalPrice,@JsonKey(name: 'line_items') List<ProductLine> lineItems,@JsonKey(name: 'member') Member? member
});


$MemberCopyWith<$Res>? get member;

}
/// @nodoc
class _$TransactionConfirmationCopyWithImpl<$Res>
    implements $TransactionConfirmationCopyWith<$Res> {
  _$TransactionConfirmationCopyWithImpl(this._self, this._then);

  final TransactionConfirmation _self;
  final $Res Function(TransactionConfirmation) _then;

/// Create a copy of TransactionConfirmation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? typedDiscount = null,Object? rounding = null,Object? totalAmount = null,Object? totalPrice = null,Object? lineItems = null,Object? member = freezed,}) {
  return _then(_self.copyWith(
typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,lineItems: null == lineItems ? _self.lineItems : lineItems // ignore: cast_nullable_to_non_nullable
as List<ProductLine>,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}
/// Create a copy of TransactionConfirmation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberCopyWith<$Res>? get member {
    if (_self.member == null) {
    return null;
  }

  return $MemberCopyWith<$Res>(_self.member!, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}


/// Adds pattern-matching-related methods to [TransactionConfirmation].
extension TransactionConfirmationPatterns on TransactionConfirmation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionConfirmation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionConfirmation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionConfirmation value)  $default,){
final _that = this;
switch (_that) {
case _TransactionConfirmation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionConfirmation value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionConfirmation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'total_amount')  double totalAmount, @JsonKey(name: 'total_price')  double totalPrice, @JsonKey(name: 'line_items')  List<ProductLine> lineItems, @JsonKey(name: 'member')  Member? member)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionConfirmation() when $default != null:
return $default(_that.typedDiscount,_that.rounding,_that.totalAmount,_that.totalPrice,_that.lineItems,_that.member);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'total_amount')  double totalAmount, @JsonKey(name: 'total_price')  double totalPrice, @JsonKey(name: 'line_items')  List<ProductLine> lineItems, @JsonKey(name: 'member')  Member? member)  $default,) {final _that = this;
switch (_that) {
case _TransactionConfirmation():
return $default(_that.typedDiscount,_that.rounding,_that.totalAmount,_that.totalPrice,_that.lineItems,_that.member);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'typed_discount')  double typedDiscount, @JsonKey(name: 'rounding')  double rounding, @JsonKey(name: 'total_amount')  double totalAmount, @JsonKey(name: 'total_price')  double totalPrice, @JsonKey(name: 'line_items')  List<ProductLine> lineItems, @JsonKey(name: 'member')  Member? member)?  $default,) {final _that = this;
switch (_that) {
case _TransactionConfirmation() when $default != null:
return $default(_that.typedDiscount,_that.rounding,_that.totalAmount,_that.totalPrice,_that.lineItems,_that.member);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionConfirmation implements TransactionConfirmation {
   _TransactionConfirmation({@JsonKey(name: 'typed_discount') required this.typedDiscount, @JsonKey(name: 'rounding') required this.rounding, @JsonKey(name: 'total_amount') required this.totalAmount, @JsonKey(name: 'total_price') required this.totalPrice, @JsonKey(name: 'line_items') required final  List<ProductLine> lineItems, @JsonKey(name: 'member') this.member}): _lineItems = lineItems;
  factory _TransactionConfirmation.fromJson(Map<String, dynamic> json) => _$TransactionConfirmationFromJson(json);

@override@JsonKey(name: 'typed_discount') final  double typedDiscount;
@override@JsonKey(name: 'rounding') final  double rounding;
@override@JsonKey(name: 'total_amount') final  double totalAmount;
@override@JsonKey(name: 'total_price') final  double totalPrice;
 final  List<ProductLine> _lineItems;
@override@JsonKey(name: 'line_items') List<ProductLine> get lineItems {
  if (_lineItems is EqualUnmodifiableListView) return _lineItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lineItems);
}

@override@JsonKey(name: 'member') final  Member? member;

/// Create a copy of TransactionConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionConfirmationCopyWith<_TransactionConfirmation> get copyWith => __$TransactionConfirmationCopyWithImpl<_TransactionConfirmation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionConfirmationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionConfirmation&&(identical(other.typedDiscount, typedDiscount) || other.typedDiscount == typedDiscount)&&(identical(other.rounding, rounding) || other.rounding == rounding)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount)&&(identical(other.totalPrice, totalPrice) || other.totalPrice == totalPrice)&&const DeepCollectionEquality().equals(other._lineItems, _lineItems)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,typedDiscount,rounding,totalAmount,totalPrice,const DeepCollectionEquality().hash(_lineItems),member);

@override
String toString() {
  return 'TransactionConfirmation(typedDiscount: $typedDiscount, rounding: $rounding, totalAmount: $totalAmount, totalPrice: $totalPrice, lineItems: $lineItems, member: $member)';
}


}

/// @nodoc
abstract mixin class _$TransactionConfirmationCopyWith<$Res> implements $TransactionConfirmationCopyWith<$Res> {
  factory _$TransactionConfirmationCopyWith(_TransactionConfirmation value, $Res Function(_TransactionConfirmation) _then) = __$TransactionConfirmationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'typed_discount') double typedDiscount,@JsonKey(name: 'rounding') double rounding,@JsonKey(name: 'total_amount') double totalAmount,@JsonKey(name: 'total_price') double totalPrice,@JsonKey(name: 'line_items') List<ProductLine> lineItems,@JsonKey(name: 'member') Member? member
});


@override $MemberCopyWith<$Res>? get member;

}
/// @nodoc
class __$TransactionConfirmationCopyWithImpl<$Res>
    implements _$TransactionConfirmationCopyWith<$Res> {
  __$TransactionConfirmationCopyWithImpl(this._self, this._then);

  final _TransactionConfirmation _self;
  final $Res Function(_TransactionConfirmation) _then;

/// Create a copy of TransactionConfirmation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? typedDiscount = null,Object? rounding = null,Object? totalAmount = null,Object? totalPrice = null,Object? lineItems = null,Object? member = freezed,}) {
  return _then(_TransactionConfirmation(
typedDiscount: null == typedDiscount ? _self.typedDiscount : typedDiscount // ignore: cast_nullable_to_non_nullable
as double,rounding: null == rounding ? _self.rounding : rounding // ignore: cast_nullable_to_non_nullable
as double,totalAmount: null == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as double,totalPrice: null == totalPrice ? _self.totalPrice : totalPrice // ignore: cast_nullable_to_non_nullable
as double,lineItems: null == lineItems ? _self._lineItems : lineItems // ignore: cast_nullable_to_non_nullable
as List<ProductLine>,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}

/// Create a copy of TransactionConfirmation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemberCopyWith<$Res>? get member {
    if (_self.member == null) {
    return null;
  }

  return $MemberCopyWith<$Res>(_self.member!, (value) {
    return _then(_self.copyWith(member: value));
  });
}
}

// dart format on
