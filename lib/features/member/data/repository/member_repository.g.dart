// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$memberRepositoryHash() => r'28d6fa17b1550e48949cd5700636674a1b1eb0bb';

/// See also [memberRepository].
@ProviderFor(memberRepository)
final memberRepositoryProvider = AutoDisposeProvider<MemberRepository>.internal(
  memberRepository,
  name: r'memberRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$memberRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MemberRepositoryRef = AutoDisposeProviderRef<MemberRepository>;
String _$fetchMembersHash() => r'27595da8e34d174480325a5616f1bbb7cd7ef511';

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

/// See also [fetchMembers].
@ProviderFor(fetchMembers)
const fetchMembersProvider = FetchMembersFamily();

/// See also [fetchMembers].
class FetchMembersFamily extends Family<AsyncValue<MemberResponse>> {
  /// See also [fetchMembers].
  const FetchMembersFamily();

  /// See also [fetchMembers].
  FetchMembersProvider call({required int page, required int pageSize}) {
    return FetchMembersProvider(page: page, pageSize: pageSize);
  }

  @override
  FetchMembersProvider getProviderOverride(
    covariant FetchMembersProvider provider,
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
  String? get name => r'fetchMembersProvider';
}

/// See also [fetchMembers].
class FetchMembersProvider extends AutoDisposeFutureProvider<MemberResponse> {
  /// See also [fetchMembers].
  FetchMembersProvider({required int page, required int pageSize})
    : this._internal(
        (ref) => fetchMembers(
          ref as FetchMembersRef,
          page: page,
          pageSize: pageSize,
        ),
        from: fetchMembersProvider,
        name: r'fetchMembersProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$fetchMembersHash,
        dependencies: FetchMembersFamily._dependencies,
        allTransitiveDependencies:
            FetchMembersFamily._allTransitiveDependencies,
        page: page,
        pageSize: pageSize,
      );

  FetchMembersProvider._internal(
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
    FutureOr<MemberResponse> Function(FetchMembersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchMembersProvider._internal(
        (ref) => create(ref as FetchMembersRef),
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
  AutoDisposeFutureProviderElement<MemberResponse> createElement() {
    return _FetchMembersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchMembersProvider &&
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
mixin FetchMembersRef on AutoDisposeFutureProviderRef<MemberResponse> {
  /// The parameter `page` of this provider.
  int get page;

  /// The parameter `pageSize` of this provider.
  int get pageSize;
}

class _FetchMembersProviderElement
    extends AutoDisposeFutureProviderElement<MemberResponse>
    with FetchMembersRef {
  _FetchMembersProviderElement(super.provider);

  @override
  int get page => (origin as FetchMembersProvider).page;
  @override
  int get pageSize => (origin as FetchMembersProvider).pageSize;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
