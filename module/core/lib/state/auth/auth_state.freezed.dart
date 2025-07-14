// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthState _$AuthStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'signIn':
      return _SignIn.fromJson(json);
    case 'signUp':
      return _SignUp.fromJson(json);
    case 'signOut':
      return _SignOut.fromJson(json);
    case 'reload':
      return _Reload.fromJson(json);
    case 'verify':
      return _Verify.fromJson(json);
    case 'reset':
      return _Reset.fromJson(json);
    case 'initial':
      return _Initial.fromJson(json);

    default:
      throw CheckedFromJsonException(json, 'runtimeType', 'AuthState',
          'Invalid union type "${json['runtimeType']}"!');
  }
}

/// @nodoc
mixin _$AuthState {
  bool get isLoading => throw _privateConstructorUsedError;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error => throw _privateConstructorUsedError;
  @UserConverter()
  User? get user => throw _privateConstructorUsedError;
  bool get isSuccess => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Serializes this AuthState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthStateCopyWith<AuthState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SignInImplCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$$SignInImplCopyWith(
          _$SignInImpl value, $Res Function(_$SignInImpl) then) =
      __$$SignInImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class __$$SignInImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$SignInImpl>
    implements _$$SignInImplCopyWith<$Res> {
  __$$SignInImplCopyWithImpl(
      _$SignInImpl _value, $Res Function(_$SignInImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$SignInImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SignInImpl implements _SignIn {
  const _$SignInImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'signIn';

  factory _$SignInImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignInImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'AuthState.signIn(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignInImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignInImplCopyWith<_$SignInImpl> get copyWith =>
      __$$SignInImplCopyWithImpl<_$SignInImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) {
    return signIn(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) {
    return signIn?.call(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(isLoading, error, user, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    return signIn(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    return signIn?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    if (signIn != null) {
      return signIn(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SignInImplToJson(
      this,
    );
  }
}

abstract class _SignIn implements AuthState {
  const factory _SignIn(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseAuthException? error,
      @UserConverter() final User? user,
      final bool isSuccess}) = _$SignInImpl;

  factory _SignIn.fromJson(Map<String, dynamic> json) = _$SignInImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @override
  @UserConverter()
  User? get user;
  @override
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignInImplCopyWith<_$SignInImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SignUpImplCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$$SignUpImplCopyWith(
          _$SignUpImpl value, $Res Function(_$SignUpImpl) then) =
      __$$SignUpImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class __$$SignUpImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$SignUpImpl>
    implements _$$SignUpImplCopyWith<$Res> {
  __$$SignUpImplCopyWithImpl(
      _$SignUpImpl _value, $Res Function(_$SignUpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$SignUpImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SignUpImpl implements _SignUp {
  const _$SignUpImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'signUp';

  factory _$SignUpImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignUpImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'AuthState.signUp(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpImplCopyWith<_$SignUpImpl> get copyWith =>
      __$$SignUpImplCopyWithImpl<_$SignUpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) {
    return signUp(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) {
    return signUp?.call(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) {
    if (signUp != null) {
      return signUp(isLoading, error, user, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    return signUp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    return signUp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    if (signUp != null) {
      return signUp(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SignUpImplToJson(
      this,
    );
  }
}

abstract class _SignUp implements AuthState {
  const factory _SignUp(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseAuthException? error,
      @UserConverter() final User? user,
      final bool isSuccess}) = _$SignUpImpl;

  factory _SignUp.fromJson(Map<String, dynamic> json) = _$SignUpImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @override
  @UserConverter()
  User? get user;
  @override
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpImplCopyWith<_$SignUpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SignOutImplCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$$SignOutImplCopyWith(
          _$SignOutImpl value, $Res Function(_$SignOutImpl) then) =
      __$$SignOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class __$$SignOutImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$SignOutImpl>
    implements _$$SignOutImplCopyWith<$Res> {
  __$$SignOutImplCopyWithImpl(
      _$SignOutImpl _value, $Res Function(_$SignOutImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$SignOutImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SignOutImpl implements _SignOut {
  const _$SignOutImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'signOut';

  factory _$SignOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignOutImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'AuthState.signOut(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignOutImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignOutImplCopyWith<_$SignOutImpl> get copyWith =>
      __$$SignOutImplCopyWithImpl<_$SignOutImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) {
    return signOut(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) {
    return signOut?.call(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) {
    if (signOut != null) {
      return signOut(isLoading, error, user, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    return signOut(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    return signOut?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    if (signOut != null) {
      return signOut(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$SignOutImplToJson(
      this,
    );
  }
}

abstract class _SignOut implements AuthState {
  const factory _SignOut(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseAuthException? error,
      @UserConverter() final User? user,
      final bool isSuccess}) = _$SignOutImpl;

  factory _SignOut.fromJson(Map<String, dynamic> json) = _$SignOutImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @override
  @UserConverter()
  User? get user;
  @override
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignOutImplCopyWith<_$SignOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ReloadImplCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$$ReloadImplCopyWith(
          _$ReloadImpl value, $Res Function(_$ReloadImpl) then) =
      __$$ReloadImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class __$$ReloadImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$ReloadImpl>
    implements _$$ReloadImplCopyWith<$Res> {
  __$$ReloadImplCopyWithImpl(
      _$ReloadImpl _value, $Res Function(_$ReloadImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$ReloadImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReloadImpl implements _Reload {
  const _$ReloadImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'reload';

  factory _$ReloadImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReloadImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'AuthState.reload(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReloadImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReloadImplCopyWith<_$ReloadImpl> get copyWith =>
      __$$ReloadImplCopyWithImpl<_$ReloadImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) {
    return reload(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) {
    return reload?.call(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) {
    if (reload != null) {
      return reload(isLoading, error, user, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    return reload(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    return reload?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    if (reload != null) {
      return reload(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ReloadImplToJson(
      this,
    );
  }
}

abstract class _Reload implements AuthState {
  const factory _Reload(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseAuthException? error,
      @UserConverter() final User? user,
      final bool isSuccess}) = _$ReloadImpl;

  factory _Reload.fromJson(Map<String, dynamic> json) = _$ReloadImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @override
  @UserConverter()
  User? get user;
  @override
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReloadImplCopyWith<_$ReloadImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyImplCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$$VerifyImplCopyWith(
          _$VerifyImpl value, $Res Function(_$VerifyImpl) then) =
      __$$VerifyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class __$$VerifyImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$VerifyImpl>
    implements _$$VerifyImplCopyWith<$Res> {
  __$$VerifyImplCopyWithImpl(
      _$VerifyImpl _value, $Res Function(_$VerifyImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$VerifyImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyImpl implements _Verify {
  const _$VerifyImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'verify';

  factory _$VerifyImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'AuthState.verify(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyImplCopyWith<_$VerifyImpl> get copyWith =>
      __$$VerifyImplCopyWithImpl<_$VerifyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) {
    return verify(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) {
    return verify?.call(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) {
    if (verify != null) {
      return verify(isLoading, error, user, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    return verify(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    return verify?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    if (verify != null) {
      return verify(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyImplToJson(
      this,
    );
  }
}

abstract class _Verify implements AuthState {
  const factory _Verify(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseAuthException? error,
      @UserConverter() final User? user,
      final bool isSuccess}) = _$VerifyImpl;

  factory _Verify.fromJson(Map<String, dynamic> json) = _$VerifyImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @override
  @UserConverter()
  User? get user;
  @override
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyImplCopyWith<_$VerifyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResetImplCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$$ResetImplCopyWith(
          _$ResetImpl value, $Res Function(_$ResetImpl) then) =
      __$$ResetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class __$$ResetImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$ResetImpl>
    implements _$$ResetImplCopyWith<$Res> {
  __$$ResetImplCopyWithImpl(
      _$ResetImpl _value, $Res Function(_$ResetImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$ResetImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _value.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ResetImpl implements _Reset {
  const _$ResetImpl(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'reset';

  factory _$ResetImpl.fromJson(Map<String, dynamic> json) =>
      _$$ResetImplFromJson(json);

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'AuthState.reset(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResetImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResetImplCopyWith<_$ResetImpl> get copyWith =>
      __$$ResetImplCopyWithImpl<_$ResetImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) {
    return reset(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) {
    return reset?.call(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(isLoading, error, user, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    return reset(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    return reset?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    if (reset != null) {
      return reset(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ResetImplToJson(
      this,
    );
  }
}

abstract class _Reset implements AuthState {
  const factory _Reset(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseAuthException? error,
      @UserConverter() final User? user,
      final bool isSuccess}) = _$ResetImpl;

  factory _Reset.fromJson(Map<String, dynamic> json) = _$ResetImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @override
  @UserConverter()
  User? get user;
  @override
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResetImplCopyWith<_$ResetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_$InitialImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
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
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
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
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'AuthState.initial(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitialImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  /// Create a copy of AuthState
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
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signIn,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signUp,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        signOut,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reload,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        verify,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        reset,
    required TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)
        initial,
  }) {
    return initial(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult? Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
  }) {
    return initial?.call(isLoading, error, user, isSuccess);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signIn,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signUp,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        signOut,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reload,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        verify,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        reset,
    TResult Function(
            bool isLoading,
            @JsonKey(includeFromJson: false, includeToJson: false)
            FirebaseAuthException? error,
            @UserConverter() User? user,
            bool isSuccess)?
        initial,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(isLoading, error, user, isSuccess);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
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

abstract class _Initial implements AuthState {
  const factory _Initial(
      {final bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      final FirebaseAuthException? error,
      @UserConverter() final User? user,
      final bool isSuccess}) = _$InitialImpl;

  factory _Initial.fromJson(Map<String, dynamic> json) = _$InitialImpl.fromJson;

  @override
  bool get isLoading;
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @override
  @UserConverter()
  User? get user;
  @override
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
