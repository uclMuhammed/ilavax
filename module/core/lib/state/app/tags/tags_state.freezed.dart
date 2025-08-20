// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tags_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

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

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'TagsState',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$TagsState {
  bool get isLoading => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError => throw _privateConstructorUsedError;
  bool get isSuccess => throw _privateConstructorUsedError;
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
  }) =>
      throw _privateConstructorUsedError;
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
  }) =>
      throw _privateConstructorUsedError;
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
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this TagsState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagsStateCopyWith<TagsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagsStateCopyWith<$Res> {
  factory $TagsStateCopyWith(TagsState value, $Res Function(TagsState) then) =
      _$TagsStateCopyWithImpl<$Res, TagsState>;
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class _$TagsStateCopyWithImpl<$Res, $Val extends TagsState>
    implements $TagsStateCopyWith<$Res> {
  _$TagsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$TagsStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$InitialImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InitialImpl implements _Initial {
  const _$InitialImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'initial';

  factory _$InitialImpl.fromJson(Map<String, dynamic> json) =>
      _$$InitialImplFromJson(json);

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

  @override
  String toString() {
    return 'TagsState.initial(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitialImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  /// Create a copy of TagsState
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
  }) {
    return initial(isLoading, isError, isSuccess);
  }

  @override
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
  }) {
    return initial?.call(isLoading, isError, isSuccess);
  }

  @override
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
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(isLoading, isError, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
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

abstract class _Initial implements TagsState {
  const factory _Initial(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess}) = _$InitialImpl;

  factory _Initial.fromJson(Map<String, dynamic> json) = _$InitialImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetImplCopyWith<$Res> implements $TagsStateCopyWith<$Res> {
  factory _$$GetImplCopyWith(_$GetImpl value, $Res Function(_$GetImpl) then) =
      __$$GetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$$GetImplCopyWithImpl<$Res>
    extends _$TagsStateCopyWithImpl<$Res, _$GetImpl>
    implements _$$GetImplCopyWith<$Res> {
  __$$GetImplCopyWithImpl(_$GetImpl _value, $Res Function(_$GetImpl) _then)
      : super(_value, _then);

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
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

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TagsState.get(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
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
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  /// Create a copy of TagsState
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
  }) {
    return get(isLoading, isError, isSuccess);
  }

  @override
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
  }) {
    return get?.call(isLoading, isError, isSuccess);
  }

  @override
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
    required TResult orElse(),
  }) {
    if (get != null) {
      return get(isLoading, isError, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
  }) {
    return get(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
  }) {
    return get?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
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

abstract class _Get implements TagsState {
  const factory _Get(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess}) = _$GetImpl;

  factory _Get.fromJson(Map<String, dynamic> json) = _$GetImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetImplCopyWith<_$GetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CreateImplCopyWith<$Res> implements $TagsStateCopyWith<$Res> {
  factory _$$CreateImplCopyWith(
          _$CreateImpl value, $Res Function(_$CreateImpl) then) =
      __$$CreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$$CreateImplCopyWithImpl<$Res>
    extends _$TagsStateCopyWithImpl<$Res, _$CreateImpl>
    implements _$$CreateImplCopyWith<$Res> {
  __$$CreateImplCopyWithImpl(
      _$CreateImpl _value, $Res Function(_$CreateImpl) _then)
      : super(_value, _then);

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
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

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TagsState.create(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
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
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  /// Create a copy of TagsState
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
  }) {
    return create(isLoading, isError, isSuccess);
  }

  @override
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
  }) {
    return create?.call(isLoading, isError, isSuccess);
  }

  @override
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
    required TResult orElse(),
  }) {
    if (create != null) {
      return create(isLoading, isError, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
  }) {
    return create(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
  }) {
    return create?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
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

abstract class _Create implements TagsState {
  const factory _Create(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess}) = _$CreateImpl;

  factory _Create.fromJson(Map<String, dynamic> json) = _$CreateImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateImplCopyWith<_$CreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateImplCopyWith<$Res> implements $TagsStateCopyWith<$Res> {
  factory _$$UpdateImplCopyWith(
          _$UpdateImpl value, $Res Function(_$UpdateImpl) then) =
      __$$UpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$$UpdateImplCopyWithImpl<$Res>
    extends _$TagsStateCopyWithImpl<$Res, _$UpdateImpl>
    implements _$$UpdateImplCopyWith<$Res> {
  __$$UpdateImplCopyWithImpl(
      _$UpdateImpl _value, $Res Function(_$UpdateImpl) _then)
      : super(_value, _then);

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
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

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TagsState.update(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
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
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  /// Create a copy of TagsState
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
  }) {
    return update(isLoading, isError, isSuccess);
  }

  @override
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
  }) {
    return update?.call(isLoading, isError, isSuccess);
  }

  @override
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
    required TResult orElse(),
  }) {
    if (update != null) {
      return update(isLoading, isError, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
  }) {
    return update(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
  }) {
    return update?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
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

abstract class _Update implements TagsState {
  const factory _Update(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess}) = _$UpdateImpl;

  factory _Update.fromJson(Map<String, dynamic> json) = _$UpdateImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateImplCopyWith<_$UpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteImplCopyWith<$Res> implements $TagsStateCopyWith<$Res> {
  factory _$$DeleteImplCopyWith(
          _$DeleteImpl value, $Res Function(_$DeleteImpl) then) =
      __$$DeleteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$$DeleteImplCopyWithImpl<$Res>
    extends _$TagsStateCopyWithImpl<$Res, _$DeleteImpl>
    implements _$$DeleteImplCopyWith<$Res> {
  __$$DeleteImplCopyWithImpl(
      _$DeleteImpl _value, $Res Function(_$DeleteImpl) _then)
      : super(_value, _then);

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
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

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'TagsState.delete(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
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
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  /// Create a copy of TagsState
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
  }) {
    return delete(isLoading, isError, isSuccess);
  }

  @override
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
  }) {
    return delete?.call(isLoading, isError, isSuccess);
  }

  @override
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
    required TResult orElse(),
  }) {
    if (delete != null) {
      return delete(isLoading, isError, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
  }) {
    return delete(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
  }) {
    return delete?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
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

abstract class _Delete implements TagsState {
  const factory _Delete(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess}) = _$DeleteImpl;

  factory _Delete.fromJson(Map<String, dynamic> json) = _$DeleteImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeleteImplCopyWith<_$DeleteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReorderImplCopyWith<$Res>
    implements $TagsStateCopyWith<$Res> {
  factory _$$ReorderImplCopyWith(
          _$ReorderImpl value, $Res Function(_$ReorderImpl) then) =
      __$$ReorderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseException? isError,
      bool isSuccess});
}

/// @nodoc
class __$$ReorderImplCopyWithImpl<$Res>
    extends _$TagsStateCopyWithImpl<$Res, _$ReorderImpl>
    implements _$$ReorderImplCopyWith<$Res> {
  __$$ReorderImplCopyWithImpl(
      _$ReorderImpl _value, $Res Function(_$ReorderImpl) _then)
      : super(_value, _then);

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isError = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$ReorderImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReorderImpl implements _Reorder {
  const _$ReorderImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.isError,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'reorder';

  factory _$ReorderImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReorderImplFromJson(json);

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

  @override
  String toString() {
    return 'TagsState.reorder(isLoading: $isLoading, isError: $isError, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReorderImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isError, isError) || other.isError == isError) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isLoading, isError, isSuccess);

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReorderImplCopyWith<_$ReorderImpl> get copyWith =>
      __$$ReorderImplCopyWithImpl<_$ReorderImpl>(this, _$identity);

  @override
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
  }) {
    return reorder(isLoading, isError, isSuccess);
  }

  @override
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
  }) {
    return reorder?.call(isLoading, isError, isSuccess);
  }

  @override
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
    required TResult orElse(),
  }) {
    if (reorder != null) {
      return reorder(isLoading, isError, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Get value) get,
    required TResult Function(_Create value) create,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Reorder value) reorder,
  }) {
    return reorder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Get value)? get,
    TResult? Function(_Create value)? create,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Reorder value)? reorder,
  }) {
    return reorder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Get value)? get,
    TResult Function(_Create value)? create,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Reorder value)? reorder,
    required TResult orElse(),
  }) {
    if (reorder != null) {
      return reorder(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ReorderImplToJson(
      this,
    );
  }
}

abstract class _Reorder implements TagsState {
  const factory _Reorder(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseException? isError,
      final bool isSuccess}) = _$ReorderImpl;

  factory _Reorder.fromJson(Map<String, dynamic> json) = _$ReorderImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseException? get isError;
  @override
  bool get isSuccess;

  /// Create a copy of TagsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReorderImplCopyWith<_$ReorderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
