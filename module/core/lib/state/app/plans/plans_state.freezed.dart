// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plans_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlansState _$PlansStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'get':
      return _Get.fromJson(json);
    case 'getById':
      return _GetById.fromJson(json);
    case 'create':
      return _Create.fromJson(json);
    case 'update':
      return _Update.fromJson(json);
    case 'managePlanUser':
      return _ManagePlanUser.fromJson(json);
    case 'delete':
      return _Delete.fromJson(json);
    case 'initial':
      return initial.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'PlansState',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$PlansState {
  bool get isLoading => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError => throw _privateConstructorUsedError;
  bool get isSuccess => throw _privateConstructorUsedError;
  dynamic get data => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this PlansState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlansStateCopyWith<PlansState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlansStateCopyWith<$Res> {
  factory $PlansStateCopyWith(
          PlansState value, $Res Function(PlansState) then) =
      _$PlansStateCopyWithImpl<$Res, PlansState>;
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class _$PlansStateCopyWithImpl<$Res, $Val extends PlansState>
    implements $PlansStateCopyWith<$Res> {
  _$PlansStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetImplCopyWith<$Res> implements $PlansStateCopyWith<$Res> {
  factory _$$GetImplCopyWith(_$GetImpl value, $Res Function(_$GetImpl) then) =
      __$$GetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class __$$GetImplCopyWithImpl<$Res>
    extends _$PlansStateCopyWithImpl<$Res, _$GetImpl>
    implements _$$GetImplCopyWith<$Res> {
  __$$GetImplCopyWithImpl(_$GetImpl _value, $Res Function(_$GetImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_$GetImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetImpl implements _Get {
  const _$GetImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'get';

  factory _$GetImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'PlansState.get(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetImplCopyWith<_$GetImpl> get copyWith =>
      __$$GetImplCopyWithImpl<_$GetImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) {
    return get(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) {
    return get?.call(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) {
    if (get != null) {
      return get(isLoading, isError, isSuccess, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) {
    return get(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) {
    return get?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) {
    if (get != null) {
      return get(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$GetImplToJson(
      this,
    );
  }
}

abstract class _Get implements PlansState {
  const factory _Get(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess,
      final dynamic data}) = _$GetImpl;

  factory _Get.fromJson(Map<String, dynamic> json) = _$GetImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;
  @override
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetImplCopyWith<_$GetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetByIdImplCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$$GetByIdImplCopyWith(
          _$GetByIdImpl value, $Res Function(_$GetByIdImpl) then) =
      __$$GetByIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class __$$GetByIdImplCopyWithImpl<$Res>
    extends _$PlansStateCopyWithImpl<$Res, _$GetByIdImpl>
    implements _$$GetByIdImplCopyWith<$Res> {
  __$$GetByIdImplCopyWithImpl(
      _$GetByIdImpl _value, $Res Function(_$GetByIdImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_$GetByIdImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetByIdImpl implements _GetById {
  const _$GetByIdImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'getById';

  factory _$GetByIdImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetByIdImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'PlansState.getById(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetByIdImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetByIdImplCopyWith<_$GetByIdImpl> get copyWith =>
      __$$GetByIdImplCopyWithImpl<_$GetByIdImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) {
    return getById(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) {
    return getById?.call(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) {
    if (getById != null) {
      return getById(isLoading, isError, isSuccess, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) {
    return getById(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) {
    return getById?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) {
    if (getById != null) {
      return getById(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$GetByIdImplToJson(
      this,
    );
  }
}

abstract class _GetById implements PlansState {
  const factory _GetById(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess,
      final dynamic data}) = _$GetByIdImpl;

  factory _GetById.fromJson(Map<String, dynamic> json) = _$GetByIdImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;
  @override
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetByIdImplCopyWith<_$GetByIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreateImplCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$$CreateImplCopyWith(
          _$CreateImpl value, $Res Function(_$CreateImpl) then) =
      __$$CreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class __$$CreateImplCopyWithImpl<$Res>
    extends _$PlansStateCopyWithImpl<$Res, _$CreateImpl>
    implements _$$CreateImplCopyWith<$Res> {
  __$$CreateImplCopyWithImpl(
      _$CreateImpl _value, $Res Function(_$CreateImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_$CreateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateImpl implements _Create {
  const _$CreateImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'create';

  factory _$CreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'PlansState.create(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateImplCopyWith<_$CreateImpl> get copyWith =>
      __$$CreateImplCopyWithImpl<_$CreateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) {
    return create(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) {
    return create?.call(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) {
    if (create != null) {
      return create(isLoading, isError, isSuccess, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) {
    return create(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) {
    return create?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) {
    if (create != null) {
      return create(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateImplToJson(
      this,
    );
  }
}

abstract class _Create implements PlansState {
  const factory _Create(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess,
      final dynamic data}) = _$CreateImpl;

  factory _Create.fromJson(Map<String, dynamic> json) = _$CreateImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;
  @override
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateImplCopyWith<_$CreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateImplCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$$UpdateImplCopyWith(
          _$UpdateImpl value, $Res Function(_$UpdateImpl) then) =
      __$$UpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class __$$UpdateImplCopyWithImpl<$Res>
    extends _$PlansStateCopyWithImpl<$Res, _$UpdateImpl>
    implements _$$UpdateImplCopyWith<$Res> {
  __$$UpdateImplCopyWithImpl(
      _$UpdateImpl _value, $Res Function(_$UpdateImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_$UpdateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateImpl implements _Update {
  const _$UpdateImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'update';

  factory _$UpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'PlansState.update(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateImplCopyWith<_$UpdateImpl> get copyWith =>
      __$$UpdateImplCopyWithImpl<_$UpdateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) {
    return update(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) {
    return update?.call(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(isLoading, isError, isSuccess, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) {
    return update(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) {
    return update?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateImplToJson(
      this,
    );
  }
}

abstract class _Update implements PlansState {
  const factory _Update(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess,
      final dynamic data}) = _$UpdateImpl;

  factory _Update.fromJson(Map<String, dynamic> json) = _$UpdateImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;
  @override
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateImplCopyWith<_$UpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ManagePlanUserImplCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$$ManagePlanUserImplCopyWith(_$ManagePlanUserImpl value,
          $Res Function(_$ManagePlanUserImpl) then) =
      __$$ManagePlanUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class __$$ManagePlanUserImplCopyWithImpl<$Res>
    extends _$PlansStateCopyWithImpl<$Res, _$ManagePlanUserImpl>
    implements _$$ManagePlanUserImplCopyWith<$Res> {
  __$$ManagePlanUserImplCopyWithImpl(
      _$ManagePlanUserImpl _value, $Res Function(_$ManagePlanUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_$ManagePlanUserImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ManagePlanUserImpl implements _ManagePlanUser {
  const _$ManagePlanUserImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const {},
      final String? $type})
      : $type = $type ?? 'managePlanUser';

  factory _$ManagePlanUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$ManagePlanUserImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'PlansState.managePlanUser(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ManagePlanUserImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ManagePlanUserImplCopyWith<_$ManagePlanUserImpl> get copyWith =>
      __$$ManagePlanUserImplCopyWithImpl<_$ManagePlanUserImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) {
    return managePlanUser(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) {
    return managePlanUser?.call(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) {
    if (managePlanUser != null) {
      return managePlanUser(isLoading, isError, isSuccess, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) {
    return managePlanUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) {
    return managePlanUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) {
    if (managePlanUser != null) {
      return managePlanUser(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ManagePlanUserImplToJson(
      this,
    );
  }
}

abstract class _ManagePlanUser implements PlansState {
  const factory _ManagePlanUser(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess,
      final dynamic data}) = _$ManagePlanUserImpl;

  factory _ManagePlanUser.fromJson(Map<String, dynamic> json) =
      _$ManagePlanUserImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;
  @override
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ManagePlanUserImplCopyWith<_$ManagePlanUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteImplCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$$DeleteImplCopyWith(
          _$DeleteImpl value, $Res Function(_$DeleteImpl) then) =
      __$$DeleteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class __$$DeleteImplCopyWithImpl<$Res>
    extends _$PlansStateCopyWithImpl<$Res, _$DeleteImpl>
    implements _$$DeleteImplCopyWith<$Res> {
  __$$DeleteImplCopyWithImpl(
      _$DeleteImpl _value, $Res Function(_$DeleteImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_$DeleteImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeleteImpl implements _Delete {
  const _$DeleteImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'delete';

  factory _$DeleteImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeleteImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'PlansState.delete(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteImplCopyWith<_$DeleteImpl> get copyWith =>
      __$$DeleteImplCopyWithImpl<_$DeleteImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) {
    return delete(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) {
    return delete?.call(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) {
    if (delete != null) {
      return delete(isLoading, isError, isSuccess, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) {
    return delete(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) {
    return delete?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) {
    if (delete != null) {
      return delete(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$DeleteImplToJson(
      this,
    );
  }
}

abstract class _Delete implements PlansState {
  const factory _Delete(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess,
      final dynamic data}) = _$DeleteImpl;

  factory _Delete.fromJson(Map<String, dynamic> json) = _$DeleteImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;
  @override
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeleteImplCopyWith<_$DeleteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$initialImplCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$$initialImplCopyWith(
          _$initialImpl value, $Res Function(_$initialImpl) then) =
      __$$initialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class __$$initialImplCopyWithImpl<$Res>
    extends _$PlansStateCopyWithImpl<$Res, _$initialImpl>
    implements _$$initialImplCopyWith<$Res> {
  __$$initialImplCopyWithImpl(
      _$initialImpl _value, $Res Function(_$initialImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_$initialImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$initialImpl implements initial {
  const _$initialImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'initial';

  factory _$initialImpl.fromJson(Map<String, dynamic> json) =>
      _$$initialImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'PlansState.initial(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$initialImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$initialImplCopyWith<_$initialImpl> get copyWith =>
      __$$initialImplCopyWithImpl<_$initialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        getById,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        managePlanUser,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)
        initial,
  }) {
    return initial(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
  }) {
    return initial?.call(isLoading, isError, isSuccess, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        getById,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        managePlanUser,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess,
            dynamic data)?
        initial,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(isLoading, isError, isSuccess, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(initial value) initial,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(initial value)? initial,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(initial value)? initial,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$initialImplToJson(
      this,
    );
  }
}

abstract class initial implements PlansState {
  const factory initial(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess,
      final dynamic data}) = _$initialImpl;

  factory initial.fromJson(Map<String, dynamic> json) = _$initialImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;
  @override
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$initialImplCopyWith<_$initialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
