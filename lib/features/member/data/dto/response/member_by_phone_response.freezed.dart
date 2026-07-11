// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_by_phone_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberByPhoneResponse {

 String get message;@JsonKey(name: 'data') Member? get member;
/// Create a copy of MemberByPhoneResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberByPhoneResponseCopyWith<MemberByPhoneResponse> get copyWith => _$MemberByPhoneResponseCopyWithImpl<MemberByPhoneResponse>(this as MemberByPhoneResponse, _$identity);

  /// Serializes this MemberByPhoneResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberByPhoneResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,member);

@override
String toString() {
  return 'MemberByPhoneResponse(message: $message, member: $member)';
}


}

/// @nodoc
abstract mixin class $MemberByPhoneResponseCopyWith<$Res>  {
  factory $MemberByPhoneResponseCopyWith(MemberByPhoneResponse value, $Res Function(MemberByPhoneResponse) _then) = _$MemberByPhoneResponseCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(name: 'data') Member? member
});


$MemberCopyWith<$Res>? get member;

}
/// @nodoc
class _$MemberByPhoneResponseCopyWithImpl<$Res>
    implements $MemberByPhoneResponseCopyWith<$Res> {
  _$MemberByPhoneResponseCopyWithImpl(this._self, this._then);

  final MemberByPhoneResponse _self;
  final $Res Function(MemberByPhoneResponse) _then;

/// Create a copy of MemberByPhoneResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? member = freezed,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}
/// Create a copy of MemberByPhoneResponse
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


/// Adds pattern-matching-related methods to [MemberByPhoneResponse].
extension MemberByPhoneResponsePatterns on MemberByPhoneResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberByPhoneResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberByPhoneResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberByPhoneResponse value)  $default,){
final _that = this;
switch (_that) {
case _MemberByPhoneResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberByPhoneResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MemberByPhoneResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  Member? member)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberByPhoneResponse() when $default != null:
return $default(_that.message,_that.member);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(name: 'data')  Member? member)  $default,) {final _that = this;
switch (_that) {
case _MemberByPhoneResponse():
return $default(_that.message,_that.member);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(name: 'data')  Member? member)?  $default,) {final _that = this;
switch (_that) {
case _MemberByPhoneResponse() when $default != null:
return $default(_that.message,_that.member);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemberByPhoneResponse implements MemberByPhoneResponse {
   _MemberByPhoneResponse({required this.message, @JsonKey(name: 'data') this.member});
  factory _MemberByPhoneResponse.fromJson(Map<String, dynamic> json) => _$MemberByPhoneResponseFromJson(json);

@override final  String message;
@override@JsonKey(name: 'data') final  Member? member;

/// Create a copy of MemberByPhoneResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberByPhoneResponseCopyWith<_MemberByPhoneResponse> get copyWith => __$MemberByPhoneResponseCopyWithImpl<_MemberByPhoneResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberByPhoneResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberByPhoneResponse&&(identical(other.message, message) || other.message == message)&&(identical(other.member, member) || other.member == member));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,member);

@override
String toString() {
  return 'MemberByPhoneResponse(message: $message, member: $member)';
}


}

/// @nodoc
abstract mixin class _$MemberByPhoneResponseCopyWith<$Res> implements $MemberByPhoneResponseCopyWith<$Res> {
  factory _$MemberByPhoneResponseCopyWith(_MemberByPhoneResponse value, $Res Function(_MemberByPhoneResponse) _then) = __$MemberByPhoneResponseCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(name: 'data') Member? member
});


@override $MemberCopyWith<$Res>? get member;

}
/// @nodoc
class __$MemberByPhoneResponseCopyWithImpl<$Res>
    implements _$MemberByPhoneResponseCopyWith<$Res> {
  __$MemberByPhoneResponseCopyWithImpl(this._self, this._then);

  final _MemberByPhoneResponse _self;
  final $Res Function(_MemberByPhoneResponse) _then;

/// Create a copy of MemberByPhoneResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? member = freezed,}) {
  return _then(_MemberByPhoneResponse(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,member: freezed == member ? _self.member : member // ignore: cast_nullable_to_non_nullable
as Member?,
  ));
}

/// Create a copy of MemberByPhoneResponse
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
