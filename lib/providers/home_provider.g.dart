// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$planStreamHash() => r'01c90ffc3214e839abb278f5a141e8b25f4812c4';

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

abstract class _$PlanStream
    extends BuildlessAutoDisposeStreamNotifier<List<UserPlanSummary>> {
  late final PlanFilter filter;

  Stream<List<UserPlanSummary>> build(
    PlanFilter filter,
  );
}

/// See also [PlanStream].
@ProviderFor(PlanStream)
const planStreamProvider = PlanStreamFamily();

/// See also [PlanStream].
class PlanStreamFamily extends Family<AsyncValue<List<UserPlanSummary>>> {
  /// See also [PlanStream].
  const PlanStreamFamily();

  /// See also [PlanStream].
  PlanStreamProvider call(
    PlanFilter filter,
  ) {
    return PlanStreamProvider(
      filter,
    );
  }

  @override
  PlanStreamProvider getProviderOverride(
    covariant PlanStreamProvider provider,
  ) {
    return call(
      provider.filter,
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
  String? get name => r'planStreamProvider';
}

/// See also [PlanStream].
class PlanStreamProvider extends AutoDisposeStreamNotifierProviderImpl<
    PlanStream, List<UserPlanSummary>> {
  /// See also [PlanStream].
  PlanStreamProvider(
    PlanFilter filter,
  ) : this._internal(
          () => PlanStream()..filter = filter,
          from: planStreamProvider,
          name: r'planStreamProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$planStreamHash,
          dependencies: PlanStreamFamily._dependencies,
          allTransitiveDependencies:
              PlanStreamFamily._allTransitiveDependencies,
          filter: filter,
        );

  PlanStreamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.filter,
  }) : super.internal();

  final PlanFilter filter;

  @override
  Stream<List<UserPlanSummary>> runNotifierBuild(
    covariant PlanStream notifier,
  ) {
    return notifier.build(
      filter,
    );
  }

  @override
  Override overrideWith(PlanStream Function() create) {
    return ProviderOverride(
      origin: this,
      override: PlanStreamProvider._internal(
        () => create()..filter = filter,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        filter: filter,
      ),
    );
  }

  @override
  AutoDisposeStreamNotifierProviderElement<PlanStream, List<UserPlanSummary>>
      createElement() {
    return _PlanStreamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlanStreamProvider && other.filter == filter;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, filter.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PlanStreamRef
    on AutoDisposeStreamNotifierProviderRef<List<UserPlanSummary>> {
  /// The parameter `filter` of this provider.
  PlanFilter get filter;
}

class _PlanStreamProviderElement
    extends AutoDisposeStreamNotifierProviderElement<PlanStream,
        List<UserPlanSummary>> with PlanStreamRef {
  _PlanStreamProviderElement(super.provider);

  @override
  PlanFilter get filter => (origin as PlanStreamProvider).filter;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
