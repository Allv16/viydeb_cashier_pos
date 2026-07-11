// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cashier_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$cashierRepositoryHash() => r'76ee6efa5e54989a8dc8f1f2e61e3caae1120028';

/// See also [cashierRepository].
@ProviderFor(cashierRepository)
final cashierRepositoryProvider =
    AutoDisposeProvider<CashierRepository>.internal(
      cashierRepository,
      name: r'cashierRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$cashierRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CashierRepositoryRef = AutoDisposeProviderRef<CashierRepository>;
String _$fetchProductsHash() => r'ba79742b76aa0e39f57f8dbf3b5e51392c493d36';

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

/// See also [fetchProducts].
@ProviderFor(fetchProducts)
const fetchProductsProvider = FetchProductsFamily();

/// See also [fetchProducts].
class FetchProductsFamily extends Family<AsyncValue<ProductsResponse>> {
  /// See also [fetchProducts].
  const FetchProductsFamily();

  /// See also [fetchProducts].
  FetchProductsProvider call({
    required int page,
    required int pageSize,
    required String query,
  }) {
    return FetchProductsProvider(page: page, pageSize: pageSize, query: query);
  }

  @override
  FetchProductsProvider getProviderOverride(
    covariant FetchProductsProvider provider,
  ) {
    return call(
      page: provider.page,
      pageSize: provider.pageSize,
      query: provider.query,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'fetchProductsProvider';
}

/// See also [fetchProducts].
class FetchProductsProvider
    extends AutoDisposeFutureProvider<ProductsResponse> {
  /// See also [fetchProducts].
  FetchProductsProvider({
    required int page,
    required int pageSize,
    required String query,
  }) : this._internal(
         (ref) => fetchProducts(
           ref as FetchProductsRef,
           page: page,
           pageSize: pageSize,
           query: query,
         ),
         from: fetchProductsProvider,
         name: r'fetchProductsProvider',
         debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
             ? null
             : _$fetchProductsHash,
         dependencies: FetchProductsFamily._dependencies,
         allTransitiveDependencies:
             FetchProductsFamily._allTransitiveDependencies,
         page: page,
         pageSize: pageSize,
         query: query,
       );

  FetchProductsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.page,
    required this.pageSize,
    required this.query,
  }) : super.internal();

  final int page;
  final int pageSize;
  final String query;

  @override
  Override overrideWith(
    FutureOr<ProductsResponse> Function(FetchProductsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchProductsProvider._internal(
        (ref) => create(ref as FetchProductsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        page: page,
        pageSize: pageSize,
        query: query,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ProductsResponse> createElement() {
    return _FetchProductsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchProductsProvider &&
        other.page == page &&
        other.pageSize == pageSize &&
        other.query == query;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, page.hashCode);
    hash = _SystemHash.combine(hash, pageSize.hashCode);
    hash = _SystemHash.combine(hash, query.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FetchProductsRef on AutoDisposeFutureProviderRef<ProductsResponse> {
  /// The parameter `page` of this provider.
  int get page;

  /// The parameter `pageSize` of this provider.
  int get pageSize;

  /// The parameter `query` of this provider.
  String get query;
}

class _FetchProductsProviderElement
    extends AutoDisposeFutureProviderElement<ProductsResponse>
    with FetchProductsRef {
  _FetchProductsProviderElement(super.provider);

  @override
  int get page => (origin as FetchProductsProvider).page;
  @override
  int get pageSize => (origin as FetchProductsProvider).pageSize;
  @override
  String get query => (origin as FetchProductsProvider).query;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
