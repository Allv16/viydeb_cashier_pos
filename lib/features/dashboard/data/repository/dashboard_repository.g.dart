// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dashboardRepositoryHash() =>
    r'6832505c0fe9f4661e747cf78901d1f9e12d4def';

/// See also [dashboardRepository].
@ProviderFor(dashboardRepository)
final dashboardRepositoryProvider =
    AutoDisposeProvider<DashboardRepository>.internal(
      dashboardRepository,
      name: r'dashboardRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$dashboardRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DashboardRepositoryRef = AutoDisposeProviderRef<DashboardRepository>;
String _$fetchDashboardSummaryHash() =>
    r'8a22577bbc1a0779e66f59a4dc0f863aac22d766';

/// See also [fetchDashboardSummary].
@ProviderFor(fetchDashboardSummary)
final fetchDashboardSummaryProvider =
    AutoDisposeFutureProvider<DashboardSummaryResponse>.internal(
      fetchDashboardSummary,
      name: r'fetchDashboardSummaryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$fetchDashboardSummaryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FetchDashboardSummaryRef =
    AutoDisposeFutureProviderRef<DashboardSummaryResponse>;
String _$fetchLastTransactionHash() =>
    r'3408945413184ac119183ace55c60c786337136a';

/// See also [fetchLastTransaction].
@ProviderFor(fetchLastTransaction)
final fetchLastTransactionProvider =
    AutoDisposeFutureProvider<LastTransactionResponse>.internal(
      fetchLastTransaction,
      name: r'fetchLastTransactionProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$fetchLastTransactionHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FetchLastTransactionRef =
    AutoDisposeFutureProviderRef<LastTransactionResponse>;
String _$fetchTransactionHash() => r'e147417d5cfcaefc782089286b90b4f71f91e91d';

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

/// See also [fetchTransaction].
@ProviderFor(fetchTransaction)
const fetchTransactionProvider = FetchTransactionFamily();

/// See also [fetchTransaction].
class FetchTransactionFamily extends Family<AsyncValue<TransactionResponse>> {
  /// See also [fetchTransaction].
  const FetchTransactionFamily();

  /// See also [fetchTransaction].
  FetchTransactionProvider call({required int page, required int pageSize}) {
    return FetchTransactionProvider(page: page, pageSize: pageSize);
  }

  @override
  FetchTransactionProvider getProviderOverride(
    covariant FetchTransactionProvider provider,
  ) {
    return call(page: provider.page, pageSize: provider.pageSize);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'fetchTransactionProvider';
}

/// See also [fetchTransaction].
class FetchTransactionProvider
    extends AutoDisposeFutureProvider<TransactionResponse> {
  /// See also [fetchTransaction].
  FetchTransactionProvider({required int page, required int pageSize})
    : this._internal(
        (ref) => fetchTransaction(
          ref as FetchTransactionRef,
          page: page,
          pageSize: pageSize,
        ),
        from: fetchTransactionProvider,
        name: r'fetchTransactionProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$fetchTransactionHash,
        dependencies: FetchTransactionFamily._dependencies,
        allTransitiveDependencies:
            FetchTransactionFamily._allTransitiveDependencies,
        page: page,
        pageSize: pageSize,
      );

  FetchTransactionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.page,
    required this.pageSize,
  }) : super.internal();

  final int page;
  final int pageSize;

  @override
  Override overrideWith(
    FutureOr<TransactionResponse> Function(FetchTransactionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchTransactionProvider._internal(
        (ref) => create(ref as FetchTransactionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        page: page,
        pageSize: pageSize,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<TransactionResponse> createElement() {
    return _FetchTransactionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchTransactionProvider &&
        other.page == page &&
        other.pageSize == pageSize;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);
    hash = _SystemHash.combine(hash, pageSize.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FetchTransactionRef on AutoDisposeFutureProviderRef<TransactionResponse> {
  /// The parameter `page` of this provider.
  int get page;

  /// The parameter `pageSize` of this provider.
  int get pageSize;
}

class _FetchTransactionProviderElement
    extends AutoDisposeFutureProviderElement<TransactionResponse>
    with FetchTransactionRef {
  _FetchTransactionProviderElement(super.provider);

  @override
  int get page => (origin as FetchTransactionProvider).page;
  @override
  int get pageSize => (origin as FetchTransactionProvider).pageSize;
}

String _$fetchReturnHash() => r'5cf5fea5e79362f4341a1f86ae1bb0aba8fba5df';

/// See also [fetchReturn].
@ProviderFor(fetchReturn)
const fetchReturnProvider = FetchReturnFamily();

/// See also [fetchReturn].
class FetchReturnFamily extends Family<AsyncValue<ReturnResponse>> {
  /// See also [fetchReturn].
  const FetchReturnFamily();

  /// See also [fetchReturn].
  FetchReturnProvider call({required int page, required int pageSize}) {
    return FetchReturnProvider(page: page, pageSize: pageSize);
  }

  @override
  FetchReturnProvider getProviderOverride(
    covariant FetchReturnProvider provider,
  ) {
    return call(page: provider.page, pageSize: provider.pageSize);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'fetchReturnProvider';
}

/// See also [fetchReturn].
class FetchReturnProvider extends AutoDisposeFutureProvider<ReturnResponse> {
  /// See also [fetchReturn].
  FetchReturnProvider({required int page, required int pageSize})
    : this._internal(
        (ref) =>
            fetchReturn(ref as FetchReturnRef, page: page, pageSize: pageSize),
        from: fetchReturnProvider,
        name: r'fetchReturnProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$fetchReturnHash,
        dependencies: FetchReturnFamily._dependencies,
        allTransitiveDependencies: FetchReturnFamily._allTransitiveDependencies,
        page: page,
        pageSize: pageSize,
      );

  FetchReturnProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.page,
    required this.pageSize,
  }) : super.internal();

  final int page;
  final int pageSize;

  @override
  Override overrideWith(
    FutureOr<ReturnResponse> Function(FetchReturnRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchReturnProvider._internal(
        (ref) => create(ref as FetchReturnRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        page: page,
        pageSize: pageSize,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ReturnResponse> createElement() {
    return _FetchReturnProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchReturnProvider &&
        other.page == page &&
        other.pageSize == pageSize;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);
    hash = _SystemHash.combine(hash, pageSize.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FetchReturnRef on AutoDisposeFutureProviderRef<ReturnResponse> {
  /// The parameter `page` of this provider.
  int get page;

  /// The parameter `pageSize` of this provider.
  int get pageSize;
}

class _FetchReturnProviderElement
    extends AutoDisposeFutureProviderElement<ReturnResponse>
    with FetchReturnRef {
  _FetchReturnProviderElement(super.provider);

  @override
  int get page => (origin as FetchReturnProvider).page;
  @override
  int get pageSize => (origin as FetchReturnProvider).pageSize;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
