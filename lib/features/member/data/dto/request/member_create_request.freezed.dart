// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberCreateRequest {

 String get name; String get address; String get phone;@JsonKey(name: "birth_date") String get birthDate;
/// Create a copy of MemberCreateRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemberCreateRequestCopyWith<MemberCreateRequest> get copyWith => _$MemberCreateRequestCopyWithImpl<MemberCreateRequest>(this as MemberCreateRequest, _$identity);

  /// Serializes this MemberCreateRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemberCreateRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,address,phone,birthDate);

@override
String toString() {
  return 'MemberCreateRequest(name: $name, address: $address, phone: $phone, birthDate: $birthDate)';
}


}

/// @nodoc
abstract mixin class $MemberCreateRequestCopyWith<$Res>  {
  factory $MemberCreateRequestCopyWith(MemberCreateRequest value, $Res Function(MemberCreateRequest) _then) = _$MemberCreateRequestCopyWithImpl;
@useResult
$Res call({
 String name, String address, String phone,@JsonKey(name: "birth_date") String birthDate
});




}
/// @nodoc
class _$MemberCreateRequestCopyWithImpl<$Res>
    implements $MemberCreateRequestCopyWith<$Res> {
  _$MemberCreateRequestCopyWithImpl(this._self, this._then);

  final MemberCreateRequest _self;
  final $Res Function(MemberCreateRequest) _then;

/// Create a copy of MemberCreateRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? address = null,Object? phone = null,Object? birthDate = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MemberCreateRequest].
extension MemberCreateRequestPatterns on MemberCreateRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemberCreateRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemberCreateRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemberCreateRequest value)  $default,){
final _that = this;
switch (_that) {
case _MemberCreateRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemberCreateRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MemberCreateRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String address,  String phone, @JsonKey(name: "birth_date")  String birthDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemberCreateRequest() when $default != null:
return $default(_that.name,_that.address,_that.phone,_that.birthDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String address,  String phone, @JsonKey(name: "birth_date")  String birthDate)  $default,) {final _that = this;
switch (_that) {
case _MemberCreateRequest():
return $default(_that.name,_that.address,_that.phone,_that.birthDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String address,  String phone, @JsonKey(name: "birth_date")  String birthDate)?  $default,) {final _that = this;
switch (_that) {
case _MemberCreateRequest() when $default != null:
return $default(_that.name,_that.address,_that.phone,_that.birthDate);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _MemberCreateRequest implements MemberCreateRequest {
   _MemberCreateRequest({required this.name, required this.address, required this.phone, @JsonKey(name: "birth_date") required this.birthDate});
  factory _MemberCreateRequest.fromJson(Map<String, dynamic> json) => _$MemberCreateRequestFromJson(json);

@override final  String name;
@override final  String address;
@override final  String phone;
@override@JsonKey(name: "birth_date") final  String birthDate;

/// Create a copy of MemberCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemberCreateRequestCopyWith<_MemberCreateRequest> get copyWith => __$MemberCreateRequestCopyWithImpl<_MemberCreateRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemberCreateRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemberCreateRequest&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,address,phone,birthDate);

@override
String toString() {
  return 'MemberCreateRequest(name: $name, address: $address, phone: $phone, birthDate: $birthDate)';
}


}

/// @nodoc
abstract mixin class _$MemberCreateRequestCopyWith<$Res> implements $MemberCreateRequestCopyWith<$Res> {
  factory _$MemberCreateRequestCopyWith(_MemberCreateRequest value, $Res Function(_MemberCreateRequest) _then) = __$MemberCreateRequestCopyWithImpl;
@override @useResult
$Res call({
 String name, String address, String phone,@JsonKey(name: "birth_date") String birthDate
});




}
/// @nodoc
class __$MemberCreateRequestCopyWithImpl<$Res>
    implements _$MemberCreateRequestCopyWith<$Res> {
  __$MemberCreateRequestCopyWithImpl(this._self, this._then);

  final _MemberCreateRequest _self;
  final $Res Function(_MemberCreateRequest) _then;

/// Create a copy of MemberCreateRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? address = null,Object? phone = null,Object? birthDate = null,}) {
  return _then(_MemberCreateRequest(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
