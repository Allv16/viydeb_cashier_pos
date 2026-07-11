// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'printer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
BluetoothDevice _$BluetoothDeviceFromJson(
  Map<String, dynamic> json
) {
    return _Printer.fromJson(
      json
    );
}

/// @nodoc
mixin _$BluetoothDevice {

@JsonKey(name: 'printer_name') String get deviceName;@JsonKey(name: 'printer_address') String get deviceMAC;
/// Create a copy of BluetoothDevice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BluetoothDeviceCopyWith<BluetoothDevice> get copyWith => _$BluetoothDeviceCopyWithImpl<BluetoothDevice>(this as BluetoothDevice, _$identity);

  /// Serializes this BluetoothDevice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BluetoothDevice&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.deviceMAC, deviceMAC) || other.deviceMAC == deviceMAC));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deviceName,deviceMAC);

@override
String toString() {
  return 'BluetoothDevice(deviceName: $deviceName, deviceMAC: $deviceMAC)';
}


}

/// @nodoc
abstract mixin class $BluetoothDeviceCopyWith<$Res>  {
  factory $BluetoothDeviceCopyWith(BluetoothDevice value, $Res Function(BluetoothDevice) _then) = _$BluetoothDeviceCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'printer_name') String deviceName,@JsonKey(name: 'printer_address') String deviceMAC
});




}
/// @nodoc
class _$BluetoothDeviceCopyWithImpl<$Res>
    implements $BluetoothDeviceCopyWith<$Res> {
  _$BluetoothDeviceCopyWithImpl(this._self, this._then);

  final BluetoothDevice _self;
  final $Res Function(BluetoothDevice) _then;

/// Create a copy of BluetoothDevice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceName = null,Object? deviceMAC = null,}) {
  return _then(_self.copyWith(
deviceName: null == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String,deviceMAC: null == deviceMAC ? _self.deviceMAC : deviceMAC // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BluetoothDevice].
extension BluetoothDevicePatterns on BluetoothDevice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Printer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Printer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Printer value)  $default,){
final _that = this;
switch (_that) {
case _Printer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Printer value)?  $default,){
final _that = this;
switch (_that) {
case _Printer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'printer_name')  String deviceName, @JsonKey(name: 'printer_address')  String deviceMAC)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Printer() when $default != null:
return $default(_that.deviceName,_that.deviceMAC);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'printer_name')  String deviceName, @JsonKey(name: 'printer_address')  String deviceMAC)  $default,) {final _that = this;
switch (_that) {
case _Printer():
return $default(_that.deviceName,_that.deviceMAC);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'printer_name')  String deviceName, @JsonKey(name: 'printer_address')  String deviceMAC)?  $default,) {final _that = this;
switch (_that) {
case _Printer() when $default != null:
return $default(_that.deviceName,_that.deviceMAC);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Printer implements BluetoothDevice {
   _Printer({@JsonKey(name: 'printer_name') required this.deviceName, @JsonKey(name: 'printer_address') required this.deviceMAC});
  factory _Printer.fromJson(Map<String, dynamic> json) => _$PrinterFromJson(json);

@override@JsonKey(name: 'printer_name') final  String deviceName;
@override@JsonKey(name: 'printer_address') final  String deviceMAC;

/// Create a copy of BluetoothDevice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterCopyWith<_Printer> get copyWith => __$PrinterCopyWithImpl<_Printer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrinterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Printer&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.deviceMAC, deviceMAC) || other.deviceMAC == deviceMAC));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,deviceName,deviceMAC);

@override
String toString() {
  return 'BluetoothDevice(deviceName: $deviceName, deviceMAC: $deviceMAC)';
}


}

/// @nodoc
abstract mixin class _$PrinterCopyWith<$Res> implements $BluetoothDeviceCopyWith<$Res> {
  factory _$PrinterCopyWith(_Printer value, $Res Function(_Printer) _then) = __$PrinterCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'printer_name') String deviceName,@JsonKey(name: 'printer_address') String deviceMAC
});




}
/// @nodoc
class __$PrinterCopyWithImpl<$Res>
    implements _$PrinterCopyWith<$Res> {
  __$PrinterCopyWithImpl(this._self, this._then);

  final _Printer _self;
  final $Res Function(_Printer) _then;

/// Create a copy of BluetoothDevice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceName = null,Object? deviceMAC = null,}) {
  return _then(_Printer(
deviceName: null == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String,deviceMAC: null == deviceMAC ? _self.deviceMAC : deviceMAC // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
