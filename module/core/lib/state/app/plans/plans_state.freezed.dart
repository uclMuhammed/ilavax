// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plans_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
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
      return _Initial.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'PlansState',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$PlansState {
  bool get isLoading;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  bool get isSuccess;
  dynamic get data;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlansStateCopyWith<PlansState> get copyWith =>
      _$PlansStateCopyWithImpl<PlansState>(this as PlansState, _$identity);

  /// Serializes this PlansState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlansState &&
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

  @override
  String toString() {
    return 'PlansState(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class $PlansStateCopyWith<$Res> {
  factory $PlansStateCopyWith(
          PlansState value, $Res Function(PlansState) _then) =
      _$PlansStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess,
      dynamic data});
}

/// @nodoc
class _$PlansStateCopyWithImpl<$Res> implements $PlansStateCopyWith<$Res> {
  _$PlansStateCopyWithImpl(this._self, this._then);

  final PlansState _self;
  final $Res Function(PlansState) _then;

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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// Adds pattern-matching-related methods to [PlansState].
extension PlansStatePatterns on PlansState {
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
    TResult Function(_Get value)? get,
    TResult Function(_GetById value)? getById,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_ManagePlanUser value)? managePlanUser,
    TResult Function(_Delete value)? delete,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Get() when get != null:
        return get(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _ManagePlanUser() when managePlanUser != null:
        return managePlanUser(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _Initial() when initial != null:
        return initial(_that);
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
    required TResult Function(_Get value) get,
    required TResult Function(_GetById value) getById,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_ManagePlanUser value) managePlanUser,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Initial value) initial,
  }) {
    final _that = this;
    switch (_that) {
      case _Get():
        return get(_that);
      case _GetById():
        return getById(_that);
      case _Create():
        return create(_that);
      case _Update():
        return update(_that);
      case _ManagePlanUser():
        return managePlanUser(_that);
      case _Delete():
        return delete(_that);
      case _Initial():
        return initial(_that);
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
    TResult? Function(_Get value)? get,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_ManagePlanUser value)? managePlanUser,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Initial value)? initial,
  }) {
    final _that = this;
    switch (_that) {
      case _Get() when get != null:
        return get(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _Create() when create != null:
        return create(_that);
      case _Update() when update != null:
        return update(_that);
      case _ManagePlanUser() when managePlanUser != null:
        return managePlanUser(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _Initial() when initial != null:
        return initial(_that);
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
    final _that = this;
    switch (_that) {
      case _Get() when get != null:
        return get(_that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _GetById() when getById != null:
        return getById(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Create() when create != null:
        return create(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Update() when update != null:
        return update(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _ManagePlanUser() when managePlanUser != null:
        return managePlanUser(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Delete() when delete != null:
        return delete(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Initial() when initial != null:
        return initial(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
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
    final _that = this;
    switch (_that) {
      case _Get():
        return get(_that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _GetById():
        return getById(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Create():
        return create(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Update():
        return update(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _ManagePlanUser():
        return managePlanUser(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Delete():
        return delete(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Initial():
        return initial(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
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
    final _that = this;
    switch (_that) {
      case _Get() when get != null:
        return get(_that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _GetById() when getById != null:
        return getById(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Create() when create != null:
        return create(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Update() when update != null:
        return update(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _ManagePlanUser() when managePlanUser != null:
        return managePlanUser(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Delete() when delete != null:
        return delete(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _Initial() when initial != null:
        return initial(
            _that.isLoading, _that.isError, _that.isSuccess, _that.data);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Get implements PlansState {
  const _Get(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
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
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of PlansState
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
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'PlansState.get(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$GetCopyWith<$Res> implements $PlansStateCopyWith<$Res> {
  factory _$GetCopyWith(_Get value, $Res Function(_Get) _then) =
      __$GetCopyWithImpl;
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
class __$GetCopyWithImpl<$Res> implements _$GetCopyWith<$Res> {
  __$GetCopyWithImpl(this._self, this._then);

  final _Get _self;
  final $Res Function(_Get) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _GetById implements PlansState {
  const _GetById(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'getById';
  factory _GetById.fromJson(Map<String, dynamic> json) =>
      _$GetByIdFromJson(json);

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

  /// Create a copy of PlansState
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
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'PlansState.getById(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$GetByIdCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$GetByIdCopyWith(_GetById value, $Res Function(_GetById) _then) =
      __$GetByIdCopyWithImpl;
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
class __$GetByIdCopyWithImpl<$Res> implements _$GetByIdCopyWith<$Res> {
  __$GetByIdCopyWithImpl(this._self, this._then);

  final _GetById _self;
  final $Res Function(_GetById) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_GetById(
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Create implements PlansState {
  const _Create(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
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
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of PlansState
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
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'PlansState.create(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) =
      __$CreateCopyWithImpl;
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
class __$CreateCopyWithImpl<$Res> implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Update implements PlansState {
  const _Update(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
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
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of PlansState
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
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'PlansState.update(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) =
      __$UpdateCopyWithImpl;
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
class __$UpdateCopyWithImpl<$Res> implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ManagePlanUser implements PlansState {
  const _ManagePlanUser(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
      final String? $type})
      : $type = $type ?? 'managePlanUser';
  factory _ManagePlanUser.fromJson(Map<String, dynamic> json) =>
      _$ManagePlanUserFromJson(json);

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

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ManagePlanUserCopyWith<_ManagePlanUser> get copyWith =>
      __$ManagePlanUserCopyWithImpl<_ManagePlanUser>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ManagePlanUserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ManagePlanUser &&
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

  @override
  String toString() {
    return 'PlansState.managePlanUser(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$ManagePlanUserCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$ManagePlanUserCopyWith(
          _ManagePlanUser value, $Res Function(_ManagePlanUser) _then) =
      __$ManagePlanUserCopyWithImpl;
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
class __$ManagePlanUserCopyWithImpl<$Res>
    implements _$ManagePlanUserCopyWith<$Res> {
  __$ManagePlanUserCopyWithImpl(this._self, this._then);

  final _ManagePlanUser _self;
  final $Res Function(_ManagePlanUser) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
  }) {
    return _then(_ManagePlanUser(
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Delete implements PlansState {
  const _Delete(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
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
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of PlansState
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
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'PlansState.delete(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) =
      __$DeleteCopyWithImpl;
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
class __$DeleteCopyWithImpl<$Res> implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Initial implements PlansState {
  const _Initial(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      this.data = const [],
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
  @override
  @JsonKey()
  final dynamic data;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of PlansState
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
                other.isSuccess == isSuccess) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess,
      const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'PlansState.initial(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res>
    implements $PlansStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) =
      __$InitialCopyWithImpl;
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
class __$InitialCopyWithImpl<$Res> implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

  /// Create a copy of PlansState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
    Object? data = freezed,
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
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

// dart format on
