// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnSummary {

@JsonKey(name: "total_underpaid") double get totalUnderpaid;@JsonKey(name: "total_discount") double get totalDiscount;@JsonKey(name: "return_count") int get returnCount;
/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReturnSummaryCopyWith<ReturnSummary> get copyWith => _$ReturnSummaryCopyWithImpl<ReturnSummary>(this as ReturnSummary, _$identity);

  /// Serializes this ReturnSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReturnSummary&&(identical(other.totalUnderpaid, totalUnderpaid) || other.totalUnderpaid == totalUnderpaid)&&(identical(other.totalDiscount, totalDiscount) || other.totalDiscount == totalDiscount)&&(identical(other.returnCount, returnCount) || other.returnCount == returnCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalUnderpaid,totalDiscount,returnCount);

@override
String toString() {
  return 'ReturnSummary(totalUnderpaid: $totalUnderpaid, totalDiscount: $totalDiscount, returnCount: $returnCount)';
}


}

/// @nodoc
abstract mixin class $ReturnSummaryCopyWith<$Res>  {
  factory $ReturnSummaryCopyWith(ReturnSummary value, $Res Function(ReturnSummary) _then) = _$ReturnSummaryCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "total_underpaid") double totalUnderpaid,@JsonKey(name: "total_discount") double totalDiscount,@JsonKey(name: "return_count") int returnCount
});




}
/// @nodoc
class _$ReturnSummaryCopyWithImpl<$Res>
    implements $ReturnSummaryCopyWith<$Res> {
  _$ReturnSummaryCopyWithImpl(this._self, this._then);

  final ReturnSummary _self;
  final $Res Function(ReturnSummary) _then;

/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalUnderpaid = null,Object? totalDiscount = null,Object? returnCount = null,}) {
  return _then(_self.copyWith(
totalUnderpaid: null == totalUnderpaid ? _self.totalUnderpaid : totalUnderpaid // ignore: cast_nullable_to_non_nullable
as double,totalDiscount: null == totalDiscount ? _self.totalDiscount : totalDiscount // ignore: cast_nullable_to_non_nullable
as double,returnCount: null == returnCount ? _self.returnCount : returnCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReturnSummary].
extension ReturnSummaryPatterns on ReturnSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReturnSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReturnSummary value)  $default,){
final _that = this;
switch (_that) {
case _ReturnSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReturnSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "total_underpaid")  double totalUnderpaid, @JsonKey(name: "total_discount")  double totalDiscount, @JsonKey(name: "return_count")  int returnCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
return $default(_that.totalUnderpaid,_that.totalDiscount,_that.returnCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "total_underpaid")  double totalUnderpaid, @JsonKey(name: "total_discount")  double totalDiscount, @JsonKey(name: "return_count")  int returnCount)  $default,) {final _that = this;
switch (_that) {
case _ReturnSummary():
return $default(_that.totalUnderpaid,_that.totalDiscount,_that.returnCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "total_underpaid")  double totalUnderpaid, @JsonKey(name: "total_discount")  double totalDiscount, @JsonKey(name: "return_count")  int returnCount)?  $default,) {final _that = this;
switch (_that) {
case _ReturnSummary() when $default != null:
return $default(_that.totalUnderpaid,_that.totalDiscount,_that.returnCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReturnSummary implements ReturnSummary {
   _ReturnSummary({@JsonKey(name: "total_underpaid") required this.totalUnderpaid, @JsonKey(name: "total_discount") required this.totalDiscount, @JsonKey(name: "return_count") required this.returnCount});
  factory _ReturnSummary.fromJson(Map<String, dynamic> json) => _$ReturnSummaryFromJson(json);

@override@JsonKey(name: "total_underpaid") final  double totalUnderpaid;
@override@JsonKey(name: "total_discount") final  double totalDiscount;
@override@JsonKey(name: "return_count") final  int returnCount;

/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnSummaryCopyWith<_ReturnSummary> get copyWith => __$ReturnSummaryCopyWithImpl<_ReturnSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReturnSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnSummary&&(identical(other.totalUnderpaid, totalUnderpaid) || other.totalUnderpaid == totalUnderpaid)&&(identical(other.totalDiscount, totalDiscount) || other.totalDiscount == totalDiscount)&&(identical(other.returnCount, returnCount) || other.returnCount == returnCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalUnderpaid,totalDiscount,returnCount);

@override
String toString() {
  return 'ReturnSummary(totalUnderpaid: $totalUnderpaid, totalDiscount: $totalDiscount, returnCount: $returnCount)';
}


}

/// @nodoc
abstract mixin class _$ReturnSummaryCopyWith<$Res> implements $ReturnSummaryCopyWith<$Res> {
  factory _$ReturnSummaryCopyWith(_ReturnSummary value, $Res Function(_ReturnSummary) _then) = __$ReturnSummaryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "total_underpaid") double totalUnderpaid,@JsonKey(name: "total_discount") double totalDiscount,@JsonKey(name: "return_count") int returnCount
});




}
/// @nodoc
class __$ReturnSummaryCopyWithImpl<$Res>
    implements _$ReturnSummaryCopyWith<$Res> {
  __$ReturnSummaryCopyWithImpl(this._self, this._then);

  final _ReturnSummary _self;
  final $Res Function(_ReturnSummary) _then;

/// Create a copy of ReturnSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalUnderpaid = null,Object? totalDiscount = null,Object? returnCount = null,}) {
  return _then(_ReturnSummary(
totalUnderpaid: null == totalUnderpaid ? _self.totalUnderpaid : totalUnderpaid // ignore: cast_nullable_to_non_nullable
as double,totalDiscount: null == totalDiscount ? _self.totalDiscount : totalDiscount // ignore: cast_nullable_to_non_nullable
as double,returnCount: null == returnCount ? _self.returnCount : returnCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
