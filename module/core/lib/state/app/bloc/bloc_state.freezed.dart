// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BlocState _$BlocStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'initial':
      return _Initial.fromJson(json);
    case 'get':
      return _Get.fromJson(json);
    case 'getById':
      return _GetById.fromJson(json);
    case 'create':
      return _Create.fromJson(json);
    case 'update':
      return _Update.fromJson(json);
    case 'delete':
      return _Delete.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'BlocState',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$BlocState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isSuccess => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError => throw _privateConstructorUsedError;
  List<Bloc> get bloc => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        initial,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        get,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        getById,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        create,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        update,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        delete,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this BlocState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BlocStateCopyWith<BlocState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BlocStateCopyWith<$Res> {
  factory $BlocStateCopyWith(BlocState value, $Res Function(BlocState) then) =
      _$BlocStateCopyWithImpl<$Res, BlocState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class _$BlocStateCopyWithImpl<$Res, $Val extends BlocState>
    implements $BlocStateCopyWith<$Res> {
  _$BlocStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _value.bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res>
    implements $BlocStateCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$BlocStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_$InitialImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _value._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InitialImpl implements _Initial {
  const _$InitialImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'initial';

  factory _$InitialImpl.fromJson(Map<String, dynamic> json) =>
      _$$InitialImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  final List<Bloc> _bloc;
  @override
  @JsonKey()
  List<Bloc> get bloc {
    if (_bloc is EqualUnmodifiableListView) return _bloc;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bloc);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'BlocState.initial(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitialImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            const DeepCollectionEquality().equals(other._bloc, _bloc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isSuccess, isError,
      const DeepCollectionEquality().hash(_bloc));

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      __$$InitialImplCopyWithImpl<_$InitialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        initial,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        get,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        getById,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        create,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        update,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        delete,
  }) {
    return initial(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
  }) {
    return initial?.call(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(isLoading, isSuccess, isError, bloc);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$InitialImplToJson(
      this,
    );
  }
}

abstract class _Initial implements BlocState {
  const factory _Initial(
      {final bool isLoading,
      final bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final List<Bloc> bloc}) = _$InitialImpl;

  factory _Initial.fromJson(Map<String, dynamic> json) = _$InitialImpl.fromJson;

  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  List<Bloc> get bloc;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetImplCopyWith<$Res> implements $BlocStateCopyWith<$Res> {
  factory _$$GetImplCopyWith(_$GetImpl value, $Res Function(_$GetImpl) then) =
      __$$GetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class __$$GetImplCopyWithImpl<$Res>
    extends _$BlocStateCopyWithImpl<$Res, _$GetImpl>
    implements _$$GetImplCopyWith<$Res> {
  __$$GetImplCopyWithImpl(_$GetImpl _value, $Res Function(_$GetImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_$GetImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _value._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetImpl implements _Get {
  const _$GetImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'get';

  factory _$GetImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  final List<Bloc> _bloc;
  @override
  @JsonKey()
  List<Bloc> get bloc {
    if (_bloc is EqualUnmodifiableListView) return _bloc;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bloc);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'BlocState.get(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            const DeepCollectionEquality().equals(other._bloc, _bloc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isSuccess, isError,
      const DeepCollectionEquality().hash(_bloc));

  /// Create a copy of BlocState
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
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        initial,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        get,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        getById,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        create,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        update,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        delete,
  }) {
    return get(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
  }) {
    return get?.call(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
    required TResult orElse(),
  }) {
    if (get != null) {
      return get(isLoading, isSuccess, isError, bloc);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) {
    return get(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) {
    return get?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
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

abstract class _Get implements BlocState {
  const factory _Get(
      {final bool isLoading,
      final bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final List<Bloc> bloc}) = _$GetImpl;

  factory _Get.fromJson(Map<String, dynamic> json) = _$GetImpl.fromJson;

  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  List<Bloc> get bloc;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetImplCopyWith<_$GetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetByIdImplCopyWith<$Res>
    implements $BlocStateCopyWith<$Res> {
  factory _$$GetByIdImplCopyWith(
          _$GetByIdImpl value, $Res Function(_$GetByIdImpl) then) =
      __$$GetByIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class __$$GetByIdImplCopyWithImpl<$Res>
    extends _$BlocStateCopyWithImpl<$Res, _$GetByIdImpl>
    implements _$$GetByIdImplCopyWith<$Res> {
  __$$GetByIdImplCopyWithImpl(
      _$GetByIdImpl _value, $Res Function(_$GetByIdImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_$GetByIdImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _value._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetByIdImpl implements _GetById {
  const _$GetByIdImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'getById';

  factory _$GetByIdImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetByIdImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  final List<Bloc> _bloc;
  @override
  @JsonKey()
  List<Bloc> get bloc {
    if (_bloc is EqualUnmodifiableListView) return _bloc;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bloc);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'BlocState.getById(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetByIdImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            const DeepCollectionEquality().equals(other._bloc, _bloc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isSuccess, isError,
      const DeepCollectionEquality().hash(_bloc));

  /// Create a copy of BlocState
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
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        initial,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        get,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        getById,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        create,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        update,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        delete,
  }) {
    return getById(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
  }) {
    return getById?.call(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
    required TResult orElse(),
  }) {
    if (getById != null) {
      return getById(isLoading, isSuccess, isError, bloc);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) {
    return getById(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) {
    return getById?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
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

abstract class _GetById implements BlocState {
  const factory _GetById(
      {final bool isLoading,
      final bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final List<Bloc> bloc}) = _$GetByIdImpl;

  factory _GetById.fromJson(Map<String, dynamic> json) = _$GetByIdImpl.fromJson;

  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  List<Bloc> get bloc;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetByIdImplCopyWith<_$GetByIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreateImplCopyWith<$Res> implements $BlocStateCopyWith<$Res> {
  factory _$$CreateImplCopyWith(
          _$CreateImpl value, $Res Function(_$CreateImpl) then) =
      __$$CreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class __$$CreateImplCopyWithImpl<$Res>
    extends _$BlocStateCopyWithImpl<$Res, _$CreateImpl>
    implements _$$CreateImplCopyWith<$Res> {
  __$$CreateImplCopyWithImpl(
      _$CreateImpl _value, $Res Function(_$CreateImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_$CreateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _value._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateImpl implements _Create {
  const _$CreateImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'create';

  factory _$CreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  final List<Bloc> _bloc;
  @override
  @JsonKey()
  List<Bloc> get bloc {
    if (_bloc is EqualUnmodifiableListView) return _bloc;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bloc);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'BlocState.create(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            const DeepCollectionEquality().equals(other._bloc, _bloc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isSuccess, isError,
      const DeepCollectionEquality().hash(_bloc));

  /// Create a copy of BlocState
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
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        initial,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        get,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        getById,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        create,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        update,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        delete,
  }) {
    return create(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
  }) {
    return create?.call(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
    required TResult orElse(),
  }) {
    if (create != null) {
      return create(isLoading, isSuccess, isError, bloc);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) {
    return create(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) {
    return create?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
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

abstract class _Create implements BlocState {
  const factory _Create(
      {final bool isLoading,
      final bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final List<Bloc> bloc}) = _$CreateImpl;

  factory _Create.fromJson(Map<String, dynamic> json) = _$CreateImpl.fromJson;

  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  List<Bloc> get bloc;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateImplCopyWith<_$CreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateImplCopyWith<$Res> implements $BlocStateCopyWith<$Res> {
  factory _$$UpdateImplCopyWith(
          _$UpdateImpl value, $Res Function(_$UpdateImpl) then) =
      __$$UpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class __$$UpdateImplCopyWithImpl<$Res>
    extends _$BlocStateCopyWithImpl<$Res, _$UpdateImpl>
    implements _$$UpdateImplCopyWith<$Res> {
  __$$UpdateImplCopyWithImpl(
      _$UpdateImpl _value, $Res Function(_$UpdateImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_$UpdateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _value._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateImpl implements _Update {
  const _$UpdateImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'update';

  factory _$UpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  final List<Bloc> _bloc;
  @override
  @JsonKey()
  List<Bloc> get bloc {
    if (_bloc is EqualUnmodifiableListView) return _bloc;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bloc);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'BlocState.update(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            const DeepCollectionEquality().equals(other._bloc, _bloc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isSuccess, isError,
      const DeepCollectionEquality().hash(_bloc));

  /// Create a copy of BlocState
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
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        initial,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        get,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        getById,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        create,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        update,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        delete,
  }) {
    return update(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
  }) {
    return update?.call(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(isLoading, isSuccess, isError, bloc);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) {
    return update(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) {
    return update?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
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

abstract class _Update implements BlocState {
  const factory _Update(
      {final bool isLoading,
      final bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final List<Bloc> bloc}) = _$UpdateImpl;

  factory _Update.fromJson(Map<String, dynamic> json) = _$UpdateImpl.fromJson;

  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  List<Bloc> get bloc;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateImplCopyWith<_$UpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteImplCopyWith<$Res> implements $BlocStateCopyWith<$Res> {
  factory _$$DeleteImplCopyWith(
          _$DeleteImpl value, $Res Function(_$DeleteImpl) then) =
      __$$DeleteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class __$$DeleteImplCopyWithImpl<$Res>
    extends _$BlocStateCopyWithImpl<$Res, _$DeleteImpl>
    implements _$$DeleteImplCopyWith<$Res> {
  __$$DeleteImplCopyWithImpl(
      _$DeleteImpl _value, $Res Function(_$DeleteImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_$DeleteImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _value.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _value._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeleteImpl implements _Delete {
  const _$DeleteImpl(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'delete';

  factory _$DeleteImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeleteImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  final List<Bloc> _bloc;
  @override
  @JsonKey()
  List<Bloc> get bloc {
    if (_bloc is EqualUnmodifiableListView) return _bloc;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bloc);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'BlocState.delete(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            const DeepCollectionEquality().equals(other._bloc, _bloc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isSuccess, isError,
      const DeepCollectionEquality().hash(_bloc));

  /// Create a copy of BlocState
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
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        initial,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        get,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        getById,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        create,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        update,
    required TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)
        delete,
  }) {
    return delete(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult? Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
  }) {
    return delete?.call(isLoading, isSuccess, isError, bloc);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        initial,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        get,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        getById,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        create,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        update,
    TResult Function(
            bool isLoading,
            bool isSuccess,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            List<Bloc> bloc)?
        delete,
    required TResult orElse(),
  }) {
    if (delete != null) {
      return delete(isLoading, isSuccess, isError, bloc);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) {
    return delete(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) {
    return delete?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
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

abstract class _Delete implements BlocState {
  const factory _Delete(
      {final bool isLoading,
      final bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final List<Bloc> bloc}) = _$DeleteImpl;

  factory _Delete.fromJson(Map<String, dynamic> json) = _$DeleteImpl.fromJson;

  @override
  bool get isLoading;
  @override
  bool get isSuccess;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  List<Bloc> get bloc;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeleteImplCopyWith<_$DeleteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
