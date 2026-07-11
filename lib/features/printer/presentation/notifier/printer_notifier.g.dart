// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'printer_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$isPrinterConnectedHash() =>
    r'7e8546f163b735b3e0a653438196864c03a0b09c';

/// See also [isPrinterConnected].
@ProviderFor(isPrinterConnected)
final isPrinterConnectedProvider = AutoDisposeFutureProvider<bool>.internal(
  isPrinterConnected,
  name: r'isPrinterConnectedProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isPrinterConnectedHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IsPrinterConnectedRef = AutoDisposeFutureProviderRef<bool>;
String _$savedDeviceNotifierHash() =>
    r'51a06fac9f548f68ea9124bdf20d527388338206';

/// See also [SavedDeviceNotifier].
@ProviderFor(SavedDeviceNotifier)
final savedDeviceNotifierProvider =
    AsyncNotifierProvider<SavedDeviceNotifier, BluetoothDevice?>.internal(
      SavedDeviceNotifier.new,
      name: r'savedDeviceNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$savedDeviceNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SavedDeviceNotifier = AsyncNotifier<BluetoothDevice?>;
String _$isPrinterLoadingHash() => r'8891f13f65c4830d9e22ecfdb86c07e20e14441c';

/// See also [IsPrinterLoading].
@ProviderFor(IsPrinterLoading)
final isPrinterLoadingProvider =
    AutoDisposeNotifierProvider<IsPrinterLoading, bool>.internal(
      IsPrinterLoading.new,
      name: r'isPrinterLoadingProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$isPrinterLoadingHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$IsPrinterLoading = AutoDisposeNotifier<bool>;
String _$printerNotifierHash() => r'0669803a27e55c2b49adfcd192a8692af8c482be';

/// See also [PrinterNotifier].
@ProviderFor(PrinterNotifier)
final printerNotifierProvider =
    AutoDisposeNotifierProvider<PrinterNotifier, void>.internal(
      PrinterNotifier.new,
      name: r'printerNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$printerNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$PrinterNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
