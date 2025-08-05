// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fetch_message_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchMessageHash() => r'ce4baa11b86e5e359e76c3032fe5efc2565367ce';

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

/// See also [fetchMessage].
@ProviderFor(fetchMessage)
const fetchMessageProvider = FetchMessageFamily();

/// See also [fetchMessage].
class FetchMessageFamily extends Family<AsyncValue<List<ChatMessageModel>>> {
  /// See also [fetchMessage].
  const FetchMessageFamily();

  /// See also [fetchMessage].
  FetchMessageProvider call(
    String chatRoomId,
  ) {
    return FetchMessageProvider(
      chatRoomId,
    );
  }

  @override
  FetchMessageProvider getProviderOverride(
    covariant FetchMessageProvider provider,
  ) {
    return call(
      provider.chatRoomId,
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
  String? get name => r'fetchMessageProvider';
}

/// See also [fetchMessage].
class FetchMessageProvider
    extends AutoDisposeStreamProvider<List<ChatMessageModel>> {
  /// See also [fetchMessage].
  FetchMessageProvider(
    String chatRoomId,
  ) : this._internal(
          (ref) => fetchMessage(
            ref as FetchMessageRef,
            chatRoomId,
          ),
          from: fetchMessageProvider,
          name: r'fetchMessageProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchMessageHash,
          dependencies: FetchMessageFamily._dependencies,
          allTransitiveDependencies:
              FetchMessageFamily._allTransitiveDependencies,
          chatRoomId: chatRoomId,
        );

  FetchMessageProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.chatRoomId,
  }) : super.internal();

  final String chatRoomId;

  @override
  Override overrideWith(
    Stream<List<ChatMessageModel>> Function(FetchMessageRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchMessageProvider._internal(
        (ref) => create(ref as FetchMessageRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        chatRoomId: chatRoomId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<ChatMessageModel>> createElement() {
    return _FetchMessageProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchMessageProvider && other.chatRoomId == chatRoomId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, chatRoomId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FetchMessageRef on AutoDisposeStreamProviderRef<List<ChatMessageModel>> {
  /// The parameter `chatRoomId` of this provider.
  String get chatRoomId;
}

class _FetchMessageProviderElement
    extends AutoDisposeStreamProviderElement<List<ChatMessageModel>>
    with FetchMessageRef {
  _FetchMessageProviderElement(super.provider);

  @override
  String get chatRoomId => (origin as FetchMessageProvider).chatRoomId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
