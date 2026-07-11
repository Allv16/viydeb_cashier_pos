// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'created_by_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatedByUser {

 String get id; String get username;
/// Create a copy of CreatedByUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatedByUserCopyWith<CreatedByUser> get copyWith => _$CreatedByUserCopyWithImpl<CreatedByUser>(this as CreatedByUser, _$identity);

  /// Serializes this CreatedByUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatedByUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username);

@override
String toString() {
  return 'CreatedByUser(id: $id, username: $username)';
}


}

/// @nodoc
abstract mixin class $CreatedByUserCopyWith<$Res>  {
  factory $CreatedByUserCopyWith(CreatedByUser value, $Res Function(CreatedByUser) _then) = _$CreatedByUserCopyWithImpl;
@useResult
$Res call({
 String id, String username
});




}
/// @nodoc
class _$CreatedByUserCopyWithImpl<$Res>
    implements $CreatedByUserCopyWith<$Res> {
  _$CreatedByUserCopyWithImpl(this._self, this._then);

  final CreatedByUser _self;
  final $Res Function(CreatedByUser) _then;

/// Create a copy of CreatedByUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatedByUser].
extension CreatedByUserPatterns on CreatedByUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatedByUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatedByUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatedByUser value)  $default,){
final _that = this;
switch (_that) {
case _CreatedByUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatedByUser value)?  $default,){
final _that = this;
switch (_that) {
case _CreatedByUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatedByUser() when $default != null:
return $default(_that.id,_that.username);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username)  $default,) {final _that = this;
switch (_that) {
case _CreatedByUser():
return $default(_that.id,_that.username);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username)?  $default,) {final _that = this;
switch (_that) {
case _CreatedByUser() when $default != null:
return $default(_that.id,_that.username);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatedByUser implements CreatedByUser {
   _CreatedByUser({required this.id, required this.username});
  factory _CreatedByUser.fromJson(Map<String, dynamic> json) => _$CreatedByUserFromJson(json);

@override final  String id;
@override final  String username;

/// Create a copy of CreatedByUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatedByUserCopyWith<_CreatedByUser> get copyWith => __$CreatedByUserCopyWithImpl<_CreatedByUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatedByUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatedByUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username);

@override
String toString() {
  return 'CreatedByUser(id: $id, username: $username)';
}


}

/// @nodoc
abstract mixin class _$CreatedByUserCopyWith<$Res> implements $CreatedByUserCopyWith<$Res> {
  factory _$CreatedByUserCopyWith(_CreatedByUser value, $Res Function(_CreatedByUser) _then) = __$CreatedByUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String username
});




}
/// @nodoc
class __$CreatedByUserCopyWithImpl<$Res>
    implements _$CreatedByUserCopyWith<$Res> {
  __$CreatedByUserCopyWithImpl(this._self, this._then);

  final _CreatedByUser _self;
  final $Res Function(_CreatedByUser) _then;

/// Create a copy of CreatedByUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,}) {
  return _then(_CreatedByUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
