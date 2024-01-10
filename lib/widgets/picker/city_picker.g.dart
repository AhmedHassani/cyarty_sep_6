// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'city_picker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getCitiesHash() => r'3fe7497b03f78a456457ba7c5d80353015b2a652';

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

/// See also [getCities].
@ProviderFor(getCities)
const getCitiesProvider = GetCitiesFamily();

/// See also [getCities].
class GetCitiesFamily extends Family<AsyncValue<GovernorateDetailsModel?>> {
  /// See also [getCities].
  const GetCitiesFamily();

  /// See also [getCities].
  GetCitiesProvider call(
    int? governorateId,
  ) {
    return GetCitiesProvider(
      governorateId,
    );
  }

  @override
  GetCitiesProvider getProviderOverride(
    covariant GetCitiesProvider provider,
  ) {
    return call(
      provider.governorateId,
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
  String? get name => r'getCitiesProvider';
}

/// See also [getCities].
class GetCitiesProvider
    extends AutoDisposeFutureProvider<GovernorateDetailsModel?> {
  /// See also [getCities].
  GetCitiesProvider(
    int? governorateId,
  ) : this._internal(
          (ref) => getCities(
            ref as GetCitiesRef,
            governorateId,
          ),
          from: getCitiesProvider,
          name: r'getCitiesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getCitiesHash,
          dependencies: GetCitiesFamily._dependencies,
          allTransitiveDependencies: GetCitiesFamily._allTransitiveDependencies,
          governorateId: governorateId,
        );

  GetCitiesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.governorateId,
  }) : super.internal();

  final int? governorateId;

  @override
  Override overrideWith(
    FutureOr<GovernorateDetailsModel?> Function(GetCitiesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetCitiesProvider._internal(
        (ref) => create(ref as GetCitiesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        governorateId: governorateId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<GovernorateDetailsModel?> createElement() {
    return _GetCitiesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetCitiesProvider && other.governorateId == governorateId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, governorateId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetCitiesRef on AutoDisposeFutureProviderRef<GovernorateDetailsModel?> {
  /// The parameter `governorateId` of this provider.
  int? get governorateId;
}

class _GetCitiesProviderElement
    extends AutoDisposeFutureProviderElement<GovernorateDetailsModel?>
    with GetCitiesRef {
  _GetCitiesProviderElement(super.provider);

  @override
  int? get governorateId => (origin as GetCitiesProvider).governorateId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
