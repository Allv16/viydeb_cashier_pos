// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$transactionRepositoryHash() =>
    r'32498018f1db7c05c1b69d9bf4ca27512a253e7a';

/// See also [transactionRepository].
@ProviderFor(transactionRepository)
final transactionRepositoryProvider =
    AutoDisposeProvider<TransactionRepository>.internal(
      transactionRepository,
      name: r'transactionRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$transactionRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TransactionRepositoryRef =
    AutoDisposeProviderRef<TransactionRepository>;
String _$getTransactionByIdHash() =>
    r'94e86230865e17abc6d0eca372213cf37e179da4';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [getTransactionById].
@ProviderFor(getTransactionById)
const getTransactionByIdProvider = GetTransactionByIdFamily();

/// See also [getTransactionById].
class GetTransactionByIdFamily extends Family<AsyncValue<RecieptResponse>> {
  /// See also [getTransactionById].
  const GetTransactionByIdFamily();

  /// See also [getTransactionById].
  GetTransactionByIdProvider call({required String transactionId}) {
    return GetTransactionByIdProvider(transactionId: transactionId);
  }

  @override
  GetTransactionByIdProvider getProviderOverride(
    covariant GetTransactionByIdProvider provider,
  ) {
    return call(transactionId: provider.transactionId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'getTransactionByIdProvider';
}

/// See also [getTransactionById].
class GetTransactionByIdProvider
    extends AutoDisposeFutureProvider<RecieptResponse> {
  /// See also [getTransactionById].
  GetTransactionByIdProvider({required String transactionId})
    : this._internal(
        (ref) => getTransactionById(
          ref as GetTransactionByIdRef,
          transactionId: transactionId,
        ),
        from: getTransactionByIdProvider,
        name: r'getTransactionByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$getTransactionByIdHash,
        dependencies: GetTransactionByIdFamily._dependencies,
        allTransitiveDependencies:
            GetTransactionByIdFamily._allTransitiveDependencies,
        transactionId: transactionId,
      );

  GetTransactionByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.transactionId,
  }) : super.internal();

  final String transactionId;

  @override
  Override overrideWith(
    FutureOr<RecieptResponse> Function(GetTransactionByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetTransactionByIdProvider._internal(
        (ref) => create(ref as GetTransactionByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        transactionId: transactionId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<RecieptResponse> createElement() {
    return _GetTransactionByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetTransactionByIdProvider &&
        other.transactionId == transactionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, transactionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetTransactionByIdRef on AutoDisposeFutureProviderRef<RecieptResponse> {
  /// The parameter `transactionId` of this provider.
  String get transactionId;
}

class _GetTransactionByIdProviderElement
    extends AutoDisposeFutureProviderElement<RecieptResponse>
    with GetTransactionByIdRef {
  _GetTransactionByIdProviderElement(super.provider);

  @override
  String get transactionId =>
      (origin as GetTransactionByIdProvider).transactionId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
