// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExpenseResponse {

 String get message;@JsonKey(name: 'data') List<Expense> get expenses;
/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseResponseCopyWith<ExpenseResponse> get copyWith => _$ExpenseResponseCopyWithImpl<ExpenseResponse>(this as ExpenseResponse, _$identity);

  /// Serializes this ExpenseResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseResponse&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.expenses, expenses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(expenses));

@override
String toString() {
  return 'ExpenseResponse(message: $message, expenses: $expenses)';
}


}

/// @nodoc
abstract mixin class $ExpenseResponseCopyWith<$Res>  {
  factory $ExpenseResponseCopyWith(ExpenseResponse value, $Res Function(ExpenseResponse) _then) = _$ExpenseResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') List<Expense> expenses
});




}
/// @nodoc
class _$ExpenseResponseCopyWithImpl<$Res>
    implements $ExpenseResponseCopyWith<$Res> {
  _$ExpenseResponseCopyWithImpl(this._self, this._then);

  final ExpenseResponse _self;
  final $Res Function(ExpenseResponse) _then;

/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? expenses = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,expenses: null == expenses ? _self.expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<Expense>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseResponse].
extension ExpenseResponsePatterns on ExpenseResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExpenseResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExpenseResponse value)  $default,){
final _that = this;
switch (_that) {
case _ExpenseResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExpenseResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  List<Expense> expenses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
return $default(_that.message,_that.expenses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  List<Expense> expenses)  $default,) {final _that = this;
switch (_that) {
case _ExpenseResponse():
return $default(_that.message,_that.expenses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  List<Expense> expenses)?  $default,) {final _that = this;
switch (_that) {
case _ExpenseResponse() when $default != null:
return $default(_that.message,_that.expenses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExpenseResponse implements ExpenseResponse {
   _ExpenseResponse({required this.message, @JsonKey(name: 'data') required final  List<Expense> expenses}): _expenses = expenses;
  factory _ExpenseResponse.fromJson(Map<String, dynamic> json) => _$ExpenseResponseFromJson(json);

@override final  String message;
 final  List<Expense> _expenses;
@override@JsonKey(name: 'data') List<Expense> get expenses {
  if (_expenses is EqualUnmodifiableListView) return _expenses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expenses);
}


/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpenseResponseCopyWith<_ExpenseResponse> get copyWith => __$ExpenseResponseCopyWithImpl<_ExpenseResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExpenseResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpenseResponse&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._expenses, _expenses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_expenses));

@override
String toString() {
  return 'ExpenseResponse(message: $message, expenses: $expenses)';
}


}

/// @nodoc
abstract mixin class _$ExpenseResponseCopyWith<$Res> implements $ExpenseResponseCopyWith<$Res> {
  factory _$ExpenseResponseCopyWith(_ExpenseResponse value, $Res Function(_ExpenseResponse) _then) = __$ExpenseResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') List<Expense> expenses
});




}
/// @nodoc
class __$ExpenseResponseCopyWithImpl<$Res>
    implements _$ExpenseResponseCopyWith<$Res> {
  __$ExpenseResponseCopyWithImpl(this._self, this._then);

  final _ExpenseResponse _self;
  final $Res Function(_ExpenseResponse) _then;

/// Create a copy of ExpenseResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? expenses = null,}) {
  return _then(_ExpenseResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,expenses: null == expenses ? _self._expenses : expenses // ignore: cast_nullable_to_non_nullable
as List<Expense>,
  ));
}


}

// dart format on
