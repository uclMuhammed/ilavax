// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plans_repo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$plansStreamHash() => r'de2bf8e1fc8373fc9fe8b22a28313af8b05b5c86';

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

/// See also [plansStream].
@ProviderFor(plansStream)
const plansStreamProvider = PlansStreamFamily();

/// See also [plansStream].
class PlansStreamFamily extends Family<AsyncValue<List<UserPlanSummary>>> {
  /// See also [plansStream].
  const PlansStreamFamily();

  /// See also [plansStream].
  PlansStreamProvider call(
    ({PlanFilter filter, int pageIndex}) args,
  ) {
    return PlansStreamProvider(
      args,
    );
  }

  @override
  PlansStreamProvider getProviderOverride(
    covariant PlansStreamProvider provider,
  ) {
    return call(
      provider.args,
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
  String? get name => r'plansStreamProvider';
}

/// See also [plansStream].
class PlansStreamProvider extends StreamProvider<List<UserPlanSummary>> {
  /// See also [plansStream].
  PlansStreamProvider(
    ({PlanFilter filter, int pageIndex}) args,
  ) : this._internal(
          (ref) => plansStream(
            ref as PlansStreamRef,
            args,
          ),
          from: plansStreamProvider,
          name: r'plansStreamProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$plansStreamHash,
          dependencies: PlansStreamFamily._dependencies,
          allTransitiveDependencies:
              PlansStreamFamily._allTransitiveDependencies,
          args: args,
        );

  PlansStreamProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.args,
  }) : super.internal();

  final ({PlanFilter filter, int pageIndex}) args;

  @override
  Override overrideWith(
    Stream<List<UserPlanSummary>> Function(PlansStreamRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PlansStreamProvider._internal(
        (ref) => create(ref as PlansStreamRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        args: args,
      ),
    );
  }

  @override
  StreamProviderElement<List<UserPlanSummary>> createElement() {
    return _PlansStreamProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlansStreamProvider && other.args == args;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, args.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PlansStreamRef on StreamProviderRef<List<UserPlanSummary>> {
  /// The parameter `args` of this provider.
  ({PlanFilter filter, int pageIndex}) get args;
}

class _PlansStreamProviderElement
    extends StreamProviderElement<List<UserPlanSummary>> with PlansStreamRef {
  _PlansStreamProviderElement(super.provider);

  @override
  ({PlanFilter filter, int pageIndex}) get args =>
      (origin as PlansStreamProvider).args;
}

String _$plansRepoHash() => r'8b585492a949867b41198a610bd31ef5f58de811';

/// See also [PlansRepo].
@ProviderFor(PlansRepo)
final plansRepoProvider = NotifierProvider<PlansRepo, PlansState>.internal(
  PlansRepo.new,
  name: r'plansRepoProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$plansRepoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PlansRepo = Notifier<PlansState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
