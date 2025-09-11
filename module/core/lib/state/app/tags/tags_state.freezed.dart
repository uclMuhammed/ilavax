// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tags_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
TagsState _$TagsStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'initial':
      return _Initial.fromJson(json);
    case 'get':
      return _Get.fromJson(json);
    case 'create':
      return _Create.fromJson(json);
    case 'update':
      return _Update.fromJson(json);
    case 'delete':
      return _Delete.fromJson(json);
    case 'reorder':
      return _Reorder.fromJson(json);
    case 'manage':
      return _Manage.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'TagsState',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$TagsState {
  bool get isLoading;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  bool get isSuccess;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TagsStateCopyWith<TagsState> get copyWith =>
      _$TagsStateCopyWithImpl<TagsState>(this as TagsState, _$identity);

  /// Serializes this TagsState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TagsState &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class $TagsStateCopyWith<$Res> {
  factory $TagsStateCopyWith(TagsState value, $Res Function(TagsState) _then) =
      _$TagsStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class _$TagsStateCopyWithImpl<$Res> implements $TagsStateCopyWith<$Res> {
  _$TagsStateCopyWithImpl(this._self, this._then);

  final TagsState _self;
  final $Res Function(TagsState) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [TagsState].
extension TagsStatePatterns on TagsState {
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
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
    TResult Function(_Manage value)? manage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Get() when get != null:
        return get(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _Reorder() when reorder != null:
        return reorder(_that);
      case _Manage() when manage != null:
        return manage(_that);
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
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
    required TResult Function(_Manage value) manage,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(_that);
      case _Get():
        return get(_that);
      case _Create():
        return create(_that);
      case _Update():
        return update(_that);
      case _Delete():
        return delete(_that);
      case _Reorder():
        return reorder(_that);
      case _Manage():
        return manage(_that);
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
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
    TResult? Function(_Manage value)? manage,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Get() when get != null:
        return get(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _Reorder() when reorder != null:
        return reorder(_that);
      case _Manage() when manage != null:
        return manage(_that);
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
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        initial,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        get,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        create,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        update,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        delete,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        reorder,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        manage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that.isLoading, _that.isError, _that.isSuccess);
      case _Get() when get != null:
        return get(_that.isLoading, _that.isError, _that.isSuccess);
      case _Create() when create != null:
        return create(_that.isLoading, _that.isError, _that.isSuccess);
      case _Update() when update != null:
        return update(_that.isLoading, _that.isError, _that.isSuccess);
      case _Delete() when delete != null:
        return delete(_that.isLoading, _that.isError, _that.isSuccess);
      case _Reorder() when reorder != null:
        return reorder(_that.isLoading, _that.isError, _that.isSuccess);
      case _Manage() when manage != null:
        return manage(_that.isLoading, _that.isError, _that.isSuccess);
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
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)
        initial,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)
        get,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)
        create,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)
        update,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)
        delete,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)
        reorder,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)
        manage,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(_that.isLoading, _that.isError, _that.isSuccess);
      case _Get():
        return get(_that.isLoading, _that.isError, _that.isSuccess);
      case _Create():
        return create(_that.isLoading, _that.isError, _that.isSuccess);
      case _Update():
        return update(_that.isLoading, _that.isError, _that.isSuccess);
      case _Delete():
        return delete(_that.isLoading, _that.isError, _that.isSuccess);
      case _Reorder():
        return reorder(_that.isLoading, _that.isError, _that.isSuccess);
      case _Manage():
        return manage(_that.isLoading, _that.isError, _that.isSuccess);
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
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        initial,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        get,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        create,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        update,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        delete,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        reorder,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseException? isError,
            bool isSuccess)?
        manage,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that.isLoading, _that.isError, _that.isSuccess);
      case _Get() when get != null:
        return get(_that.isLoading, _that.isError, _that.isSuccess);
      case _Create() when create != null:
        return create(_that.isLoading, _that.isError, _that.isSuccess);
      case _Update() when update != null:
        return update(_that.isLoading, _that.isError, _that.isSuccess);
      case _Delete() when delete != null:
        return delete(_that.isLoading, _that.isError, _that.isSuccess);
      case _Reorder() when reorder != null:
        return reorder(_that.isLoading, _that.isError, _that.isSuccess);
      case _Manage() when manage != null:
        return manage(_that.isLoading, _that.isError, _that.isSuccess);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Initial implements TagsState {
  const _Initial(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'initial';
  factory _Initial.fromJson(Map<String, dynamic> json) =>
      _$InitialFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of TagsState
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
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState.initial(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) =
      __$InitialCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$InitialCopyWithImpl<$Res> implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Initial(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Get implements TagsState {
  const _Get(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'get';
  factory _Get.fromJson(Map<String, dynamic> json) => _$GetFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of TagsState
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
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState.get(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$GetCopyWith<$Res> implements $TagsStateCopyWith<$Res> {
  factory _$GetCopyWith(_Get value, $Res Function(_Get) _then) =
      __$GetCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$GetCopyWithImpl<$Res> implements _$GetCopyWith<$Res> {
  __$GetCopyWithImpl(this._self, this._then);

  final _Get _self;
  final $Res Function(_Get) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Get(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Create implements TagsState {
  const _Create(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'create';
  factory _Create.fromJson(Map<String, dynamic> json) => _$CreateFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of TagsState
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
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState.create(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) =
      __$CreateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$CreateCopyWithImpl<$Res> implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Create(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Update implements TagsState {
  const _Update(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'update';
  factory _Update.fromJson(Map<String, dynamic> json) => _$UpdateFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of TagsState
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
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState.update(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) =
      __$UpdateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$UpdateCopyWithImpl<$Res> implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Update(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Delete implements TagsState {
  const _Delete(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'delete';
  factory _Delete.fromJson(Map<String, dynamic> json) => _$DeleteFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of TagsState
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
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState.delete(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) =
      __$DeleteCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$DeleteCopyWithImpl<$Res> implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Delete(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Reorder implements TagsState {
  const _Reorder(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'reorder';
  factory _Reorder.fromJson(Map<String, dynamic> json) =>
      _$ReorderFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReorderCopyWith<_Reorder> get copyWith =>
      __$ReorderCopyWithImpl<_Reorder>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ReorderToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Reorder &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState.reorder(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$ReorderCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$ReorderCopyWith(_Reorder value, $Res Function(_Reorder) _then) =
      __$ReorderCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$ReorderCopyWithImpl<$Res> implements _$ReorderCopyWith<$Res> {
  __$ReorderCopyWithImpl(this._self, this._then);

  final _Reorder _self;
  final $Res Function(_Reorder) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Reorder(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Manage implements TagsState {
  const _Manage(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'manage';
  factory _Manage.fromJson(Map<String, dynamic> json) => _$ManageFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseException? isError;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ManageCopyWith<_Manage> get copyWith =>
      __$ManageCopyWithImpl<_Manage>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ManageToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Manage &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  @override
  String toString() {
    return 'TagsState.manage(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$ManageCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$ManageCopyWith(_Manage value, $Res Function(_Manage) _then) =
      __$ManageCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$ManageCopyWithImpl<$Res> implements _$ManageCopyWith<$Res> {
  __$ManageCopyWithImpl(this._self, this._then);

  final _Manage _self;
  final $Res Function(_Manage) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Manage(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isError: freezed == isError
          ? _self.isError
          : isError // ignore: cast_nullable_to_non_nullable
              as FirebaseException?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
