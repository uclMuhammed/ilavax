// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bloc_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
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
  bool get isLoading;
  bool get isSuccess;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  List<Bloc> get bloc;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlocStateCopyWith<BlocState> get copyWith =>
      _$BlocStateCopyWithImpl<BlocState>(this as BlocState, _$identity);

  /// Serializes this BlocState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlocState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            const DeepCollectionEquality().equals(other.bloc, bloc));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isSuccess, isError,
      const DeepCollectionEquality().hash(bloc));

  @override
  String toString() {
    return 'BlocState(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class $BlocStateCopyWith<$Res> {
  factory $BlocStateCopyWith(BlocState value, $Res Function(BlocState) _then) =
      _$BlocStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      bool isSuccess,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      List<Bloc> bloc});
}

/// @nodoc
class _$BlocStateCopyWithImpl<$Res> implements $BlocStateCopyWith<$Res> {
  _$BlocStateCopyWithImpl(this._self, this._then);

  final BlocState _self;
  final $Res Function(BlocState) _then;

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
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _self.bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// Adds pattern-matching-related methods to [BlocState].
extension BlocStatePatterns on BlocState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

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
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Get() when get != null:
        return get(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(_that);
      case _Get():
        return get(_that);
      case _GetById():
        return getById(_that);
      case _Create():
        return create(_that);
      case _Update():
        return update(_that);
      case _Delete():
        return delete(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Get() when get != null:
        return get(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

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
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Get() when get != null:
        return get(_that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _GetById() when getById != null:
        return getById(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Create() when create != null:
        return create(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Update() when update != null:
        return update(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Delete() when delete != null:
        return delete(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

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
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Get():
        return get(_that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _GetById():
        return getById(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Create():
        return create(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Update():
        return update(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Delete():
        return delete(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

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
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Get() when get != null:
        return get(_that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _GetById() when getById != null:
        return getById(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Create() when create != null:
        return create(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Update() when update != null:
        return update(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _Delete() when delete != null:
        return delete(
            _that.isLoading, _that.isSuccess, _that.isError, _that.bloc);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Initial implements BlocState {
  const _Initial(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'initial';
  factory _Initial.fromJson(Map<String, dynamic> json) =>
      _$InitialFromJson(json);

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

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InitialCopyWith<_Initial> get copyWith =>
      __$InitialCopyWithImpl<_Initial>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$InitialToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Initial &&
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

  @override
  String toString() {
    return 'BlocState.initial(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res>
    implements $BlocStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) =
      __$InitialCopyWithImpl;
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
class __$InitialCopyWithImpl<$Res> implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_Initial(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _self._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Get implements BlocState {
  const _Get(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'get';
  factory _Get.fromJson(Map<String, dynamic> json) => _$GetFromJson(json);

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

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetCopyWith<_Get> get copyWith =>
      __$GetCopyWithImpl<_Get>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GetToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Get &&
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

  @override
  String toString() {
    return 'BlocState.get(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class _$GetCopyWith<$Res> implements $BlocStateCopyWith<$Res> {
  factory _$GetCopyWith(_Get value, $Res Function(_Get) _then) =
      __$GetCopyWithImpl;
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
class __$GetCopyWithImpl<$Res> implements _$GetCopyWith<$Res> {
  __$GetCopyWithImpl(this._self, this._then);

  final _Get _self;
  final $Res Function(_Get) _then;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_Get(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _self._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _GetById implements BlocState {
  const _GetById(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'getById';
  factory _GetById.fromJson(Map<String, dynamic> json) =>
      _$GetByIdFromJson(json);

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

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByIdCopyWith<_GetById> get copyWith =>
      __$GetByIdCopyWithImpl<_GetById>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GetByIdToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetById &&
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

  @override
  String toString() {
    return 'BlocState.getById(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class _$GetByIdCopyWith<$Res>
    implements $BlocStateCopyWith<$Res> {
  factory _$GetByIdCopyWith(_GetById value, $Res Function(_GetById) _then) =
      __$GetByIdCopyWithImpl;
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
class __$GetByIdCopyWithImpl<$Res> implements _$GetByIdCopyWith<$Res> {
  __$GetByIdCopyWithImpl(this._self, this._then);

  final _GetById _self;
  final $Res Function(_GetById) _then;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_GetById(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _self._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Create implements BlocState {
  const _Create(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'create';
  factory _Create.fromJson(Map<String, dynamic> json) => _$CreateFromJson(json);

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

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CreateCopyWith<_Create> get copyWith =>
      __$CreateCopyWithImpl<_Create>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CreateToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Create &&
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

  @override
  String toString() {
    return 'BlocState.create(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res>
    implements $BlocStateCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) =
      __$CreateCopyWithImpl;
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
class __$CreateCopyWithImpl<$Res> implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_Create(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _self._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Update implements BlocState {
  const _Update(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'update';
  factory _Update.fromJson(Map<String, dynamic> json) => _$UpdateFromJson(json);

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

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateCopyWith<_Update> get copyWith =>
      __$UpdateCopyWithImpl<_Update>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UpdateToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Update &&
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

  @override
  String toString() {
    return 'BlocState.update(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res>
    implements $BlocStateCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) =
      __$UpdateCopyWithImpl;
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
class __$UpdateCopyWithImpl<$Res> implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_Update(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _self._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Delete implements BlocState {
  const _Delete(
      {this.isLoading = false,
      this.isSuccess = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      final List<Bloc> bloc = const [],
      final String? $type})
      : _bloc = bloc,
        $type = $type ?? 'delete';
  factory _Delete.fromJson(Map<String, dynamic> json) => _$DeleteFromJson(json);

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

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeleteCopyWith<_Delete> get copyWith =>
      __$DeleteCopyWithImpl<_Delete>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeleteToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Delete &&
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

  @override
  String toString() {
    return 'BlocState.delete(isLoading: $isLoading, isSuccess: $isSuccess, isError: $isError, bloc: $bloc)';
  }
}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res>
    implements $BlocStateCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) =
      __$DeleteCopyWithImpl;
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
class __$DeleteCopyWithImpl<$Res> implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

  /// Create a copy of BlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isSuccess = null,
    Object? isError = freezed,
    Object? bloc = null,
  }) {
    return _then(_Delete(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      bloc: null == bloc
          ? _self._bloc
          : bloc // ignore: cast_nullable_to_non_nullable
              as List<Bloc>,
    ));
  }
}

// dart format on
