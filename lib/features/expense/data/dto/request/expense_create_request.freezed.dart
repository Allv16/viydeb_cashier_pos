// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseCreateRequest {

 String get date; String get reason; double get amount;@JsonKey(name: "store_id") String get storeId;
/// Create a copy of ExpenseCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCreateRequestCopyWith<ExpenseCreateRequest> get copyWith => _$ExpenseCreateRequestCopyWithImpl<ExpenseCreateRequest>(this as ExpenseCreateRequest, _$identity);

  /// Serializes this ExpenseCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCreateRequest&&(identical(other.date, date) || other.date == date)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.storeId, storeId) || other.storeId == storeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,reason,amount,storeId);

@override
String toString() {
  return 'ExpenseCreateRequest(date: $date, reason: $reason, amount: $amount, storeId: $storeId)';
}


}

/// @nodoc
abstract mixin class $ExpenseCreateRequestCopyWith<$Res>  {
  factory $ExpenseCreateRequestCopyWith(ExpenseCreateRequest value, $Res Function(ExpenseCreateRequest) _then) = _$ExpenseCreateRequestCopyWithImpl;
@useResult
$Res call({
 String date, String reason, double amount,@JsonKey(name: "store_id") String storeId
});




}
/// @nodoc
class _$ExpenseCreateRequestCopyWithImpl<$Res>
    implements $ExpenseCreateRequestCopyWith<$Res> {
  _$ExpenseCreateRequestCopyWithImpl(this._self, this._then);

  final ExpenseCreateRequest _self;
  final $Res Function(ExpenseCreateRequest) _then;

/// Create a copy of ExpenseCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? reason = null,Object? amount = null,Object? storeId = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,storeId: null == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseCreateRequest].
extension ExpenseCreateRequestPatterns on ExpenseCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String reason,  double amount, @JsonKey(name: "store_id")  String storeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseCreateRequest() when $default != null:
return $default(_that.date,_that.reason,_that.amount,_that.storeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String reason,  double amount, @JsonKey(name: "store_id")  String storeId)  $default,) {final _that = this;
switch (_that) {
case _ExpenseCreateRequest():
return $default(_that.date,_that.reason,_that.amount,_that.storeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String reason,  double amount, @JsonKey(name: "store_id")  String storeId)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseCreateRequest() when $default != null:
return $default(_that.date,_that.reason,_that.amount,_that.storeId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ExpenseCreateRequest implements ExpenseCreateRequest {
   _ExpenseCreateRequest({required this.date, required this.reason, required this.amount, @JsonKey(name: "store_id") required this.storeId});
  factory _ExpenseCreateRequest.fromJson(Map<String, dynamic> json) => _$ExpenseCreateRequestFromJson(json);

@override final  String date;
@override final  String reason;
@override final  double amount;
@override@JsonKey(name: "store_id") final  String storeId;

/// Create a copy of ExpenseCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseCreateRequestCopyWith<_ExpenseCreateRequest> get copyWith => __$ExpenseCreateRequestCopyWithImpl<_ExpenseCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseCreateRequest&&(identical(other.date, date) || other.date == date)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.storeId, storeId) || other.storeId == storeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,reason,amount,storeId);

@override
String toString() {
  return 'ExpenseCreateRequest(date: $date, reason: $reason, amount: $amount, storeId: $storeId)';
}


}

/// @nodoc
abstract mixin class _$ExpenseCreateRequestCopyWith<$Res> implements $ExpenseCreateRequestCopyWith<$Res> {
  factory _$ExpenseCreateRequestCopyWith(_ExpenseCreateRequest value, $Res Function(_ExpenseCreateRequest) _then) = __$ExpenseCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String date, String reason, double amount,@JsonKey(name: "store_id") String storeId
});




}
/// @nodoc
class __$ExpenseCreateRequestCopyWithImpl<$Res>
    implements _$ExpenseCreateRequestCopyWith<$Res> {
  __$ExpenseCreateRequestCopyWithImpl(this._self, this._then);

  final _ExpenseCreateRequest _self;
  final $Res Function(_ExpenseCreateRequest) _then;

/// Create a copy of ExpenseCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? reason = null,Object? amount = null,Object? storeId = null,}) {
  return _then(_ExpenseCreateRequest(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,storeId: null == storeId ? _self.storeId : storeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
