// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fetch_user_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchUserHash() => r'875e3cfc52b118e529e3aeed5a145bfea705cd74';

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

abstract class _$FetchUser
    extends BuildlessAutoDisposeAsyncNotifier<UserModel?> {
  late final String uid;

  FutureOr<UserModel?> build(
    String uid,
  );
}

/// See also [FetchUser].
@ProviderFor(FetchUser)
const fetchUserProvider = FetchUserFamily();

/// See also [FetchUser].
class FetchUserFamily extends Family<AsyncValue<UserModel?>> {
  /// See also [FetchUser].
  const FetchUserFamily();

  /// See also [FetchUser].
  FetchUserProvider call(
    String uid,
  ) {
    return FetchUserProvider(
      uid,
    );
  }

  @override
  FetchUserProvider getProviderOverride(
    covariant FetchUserProvider provider,
  ) {
    return call(
      provider.uid,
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
  String? get name => r'fetchUserProvider';
}

/// See also [FetchUser].
class FetchUserProvider
    extends AutoDisposeAsyncNotifierProviderImpl<FetchUser, UserModel?> {
  /// See also [FetchUser].
  FetchUserProvider(
    String uid,
  ) : this._internal(
          () => FetchUser()..uid = uid,
          from: fetchUserProvider,
          name: r'fetchUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchUserHash,
          dependencies: FetchUserFamily._dependencies,
          allTransitiveDependencies: FetchUserFamily._allTransitiveDependencies,
          uid: uid,
        );

  FetchUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.uid,
  }) : super.internal();

  final String uid;

  @override
  FutureOr<UserModel?> runNotifierBuild(
    covariant FetchUser notifier,
  ) {
    return notifier.build(
      uid,
    );
  }

  @override
  Override overrideWith(FetchUser Function() create) {
    return ProviderOverride(
      origin: this,
      override: FetchUserProvider._internal(
        () => create()..uid = uid,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        uid: uid,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<FetchUser, UserModel?>
      createElement() {
    return _FetchUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchUserProvider && other.uid == uid;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, uid.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FetchUserRef on AutoDisposeAsyncNotifierProviderRef<UserModel?> {
  /// The parameter `uid` of this provider.
  String get uid;
}

class _FetchUserProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<FetchUser, UserModel?>
    with FetchUserRef {
  _FetchUserProviderElement(super.provider);

  @override
  String get uid => (origin as FetchUserProvider).uid;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
