// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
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
  bool get isLoading;
  @JsonKey(includeFromJson: false, includeToJson: false)
  FirebaseAuthException? get error;
  @UserConverter()
  User? get user;
  bool get isSuccess;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthStateCopyWith<AuthState> get copyWith =>
      _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);

  /// Serializes this AuthState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthState &&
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

  @override
  String toString() {
    return 'AuthState(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) =
      _$AuthStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isLoading,
      @JsonKey(includeFromJson: false, includeToJson: false)
      FirebaseAuthException? error,
      @UserConverter() User? user,
      bool isSuccess});
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res> implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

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
    return _then(_self.copyWith(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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
    TResult Function(_SignIn value)? signIn,
    TResult Function(_SignUp value)? signUp,
    TResult Function(_SignOut value)? signOut,
    TResult Function(_Reload value)? reload,
    TResult Function(_Verify value)? verify,
    TResult Function(_Reset value)? reset,
    TResult Function(_Initial value)? initial,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SignIn() when signIn != null:
        return signIn(_that);
      case _SignUp() when signUp != null:
        return signUp(_that);
      case _SignOut() when signOut != null:
        return signOut(_that);
      case _Reload() when reload != null:
        return reload(_that);
      case _Verify() when verify != null:
        return verify(_that);
      case _Reset() when reset != null:
        return reset(_that);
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
    required TResult Function(_SignIn value) signIn,
    required TResult Function(_SignUp value) signUp,
    required TResult Function(_SignOut value) signOut,
    required TResult Function(_Reload value) reload,
    required TResult Function(_Verify value) verify,
    required TResult Function(_Reset value) reset,
    required TResult Function(_Initial value) initial,
  }) {
    final _that = this;
    switch (_that) {
      case _SignIn():
        return signIn(_that);
      case _SignUp():
        return signUp(_that);
      case _SignOut():
        return signOut(_that);
      case _Reload():
        return reload(_that);
      case _Verify():
        return verify(_that);
      case _Reset():
        return reset(_that);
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
    TResult? Function(_SignIn value)? signIn,
    TResult? Function(_SignUp value)? signUp,
    TResult? Function(_SignOut value)? signOut,
    TResult? Function(_Reload value)? reload,
    TResult? Function(_Verify value)? verify,
    TResult? Function(_Reset value)? reset,
    TResult? Function(_Initial value)? initial,
  }) {
    final _that = this;
    switch (_that) {
      case _SignIn() when signIn != null:
        return signIn(_that);
      case _SignUp() when signUp != null:
        return signUp(_that);
      case _SignOut() when signOut != null:
        return signOut(_that);
      case _Reload() when reload != null:
        return reload(_that);
      case _Verify() when verify != null:
        return verify(_that);
      case _Reset() when reset != null:
        return reset(_that);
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
    final _that = this;
    switch (_that) {
      case _SignIn() when signIn != null:
        return signIn(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _SignUp() when signUp != null:
        return signUp(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _SignOut() when signOut != null:
        return signOut(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Reload() when reload != null:
        return reload(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Verify() when verify != null:
        return verify(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Reset() when reset != null:
        return reset(_that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Initial() when initial != null:
        return initial(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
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
    final _that = this;
    switch (_that) {
      case _SignIn():
        return signIn(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _SignUp():
        return signUp(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _SignOut():
        return signOut(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Reload():
        return reload(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Verify():
        return verify(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Reset():
        return reset(_that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Initial():
        return initial(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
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
    final _that = this;
    switch (_that) {
      case _SignIn() when signIn != null:
        return signIn(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _SignUp() when signUp != null:
        return signUp(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _SignOut() when signOut != null:
        return signOut(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Reload() when reload != null:
        return reload(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Verify() when verify != null:
        return verify(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Reset() when reset != null:
        return reset(_that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _Initial() when initial != null:
        return initial(
            _that.isLoading, _that.error, _that.user, _that.isSuccess);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SignIn implements AuthState {
  const _SignIn(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'signIn';
  factory _SignIn.fromJson(Map<String, dynamic> json) => _$SignInFromJson(json);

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

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignInCopyWith<_SignIn> get copyWith =>
      __$SignInCopyWithImpl<_SignIn>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignInToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignIn &&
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

  @override
  String toString() {
    return 'AuthState.signIn(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$SignInCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$SignInCopyWith(_SignIn value, $Res Function(_SignIn) _then) =
      __$SignInCopyWithImpl;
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
class __$SignInCopyWithImpl<$Res> implements _$SignInCopyWith<$Res> {
  __$SignInCopyWithImpl(this._self, this._then);

  final _SignIn _self;
  final $Res Function(_SignIn) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_SignIn(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SignUp implements AuthState {
  const _SignUp(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'signUp';
  factory _SignUp.fromJson(Map<String, dynamic> json) => _$SignUpFromJson(json);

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

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignUpCopyWith<_SignUp> get copyWith =>
      __$SignUpCopyWithImpl<_SignUp>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignUpToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignUp &&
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

  @override
  String toString() {
    return 'AuthState.signUp(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$SignUpCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$SignUpCopyWith(_SignUp value, $Res Function(_SignUp) _then) =
      __$SignUpCopyWithImpl;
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
class __$SignUpCopyWithImpl<$Res> implements _$SignUpCopyWith<$Res> {
  __$SignUpCopyWithImpl(this._self, this._then);

  final _SignUp _self;
  final $Res Function(_SignUp) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_SignUp(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SignOut implements AuthState {
  const _SignOut(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'signOut';
  factory _SignOut.fromJson(Map<String, dynamic> json) =>
      _$SignOutFromJson(json);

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

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignOutCopyWith<_SignOut> get copyWith =>
      __$SignOutCopyWithImpl<_SignOut>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignOutToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignOut &&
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

  @override
  String toString() {
    return 'AuthState.signOut(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$SignOutCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$SignOutCopyWith(_SignOut value, $Res Function(_SignOut) _then) =
      __$SignOutCopyWithImpl;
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
class __$SignOutCopyWithImpl<$Res> implements _$SignOutCopyWith<$Res> {
  __$SignOutCopyWithImpl(this._self, this._then);

  final _SignOut _self;
  final $Res Function(_SignOut) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_SignOut(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Reload implements AuthState {
  const _Reload(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'reload';
  factory _Reload.fromJson(Map<String, dynamic> json) => _$ReloadFromJson(json);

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

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReloadCopyWith<_Reload> get copyWith =>
      __$ReloadCopyWithImpl<_Reload>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ReloadToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Reload &&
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

  @override
  String toString() {
    return 'AuthState.reload(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$ReloadCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$ReloadCopyWith(_Reload value, $Res Function(_Reload) _then) =
      __$ReloadCopyWithImpl;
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
class __$ReloadCopyWithImpl<$Res> implements _$ReloadCopyWith<$Res> {
  __$ReloadCopyWithImpl(this._self, this._then);

  final _Reload _self;
  final $Res Function(_Reload) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Reload(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Verify implements AuthState {
  const _Verify(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'verify';
  factory _Verify.fromJson(Map<String, dynamic> json) => _$VerifyFromJson(json);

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

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VerifyCopyWith<_Verify> get copyWith =>
      __$VerifyCopyWithImpl<_Verify>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$VerifyToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Verify &&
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

  @override
  String toString() {
    return 'AuthState.verify(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$VerifyCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$VerifyCopyWith(_Verify value, $Res Function(_Verify) _then) =
      __$VerifyCopyWithImpl;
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
class __$VerifyCopyWithImpl<$Res> implements _$VerifyCopyWith<$Res> {
  __$VerifyCopyWithImpl(this._self, this._then);

  final _Verify _self;
  final $Res Function(_Verify) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Verify(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Reset implements AuthState {
  const _Reset(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
      this.isSuccess = false,
      final String? $type})
      : $type = $type ?? 'reset';
  factory _Reset.fromJson(Map<String, dynamic> json) => _$ResetFromJson(json);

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

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ResetCopyWith<_Reset> get copyWith =>
      __$ResetCopyWithImpl<_Reset>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ResetToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Reset &&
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

  @override
  String toString() {
    return 'AuthState.reset(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$ResetCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$ResetCopyWith(_Reset value, $Res Function(_Reset) _then) =
      __$ResetCopyWithImpl;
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
class __$ResetCopyWithImpl<$Res> implements _$ResetCopyWith<$Res> {
  __$ResetCopyWithImpl(this._self, this._then);

  final _Reset _self;
  final $Res Function(_Reset) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Reset(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Initial implements AuthState {
  const _Initial(
      {this.isLoading = false,
      @JsonKey(includeFromJson: false, includeToJson: false) this.error,
      @UserConverter() this.user,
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
  final FirebaseAuthException? error;
  @override
  @UserConverter()
  final User? user;
  @override
  @JsonKey()
  final bool isSuccess;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of AuthState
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
            (identical(other.error, error) || other.error == error) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.isSuccess, isSuccess) ||
                other.isSuccess == isSuccess));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isLoading, error, user, isSuccess);

  @override
  String toString() {
    return 'AuthState.initial(isLoading: $isLoading, error: $error, user: $user, isSuccess: $isSuccess)';
  }
}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) =
      __$InitialCopyWithImpl;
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
class __$InitialCopyWithImpl<$Res> implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? user = freezed,
    Object? isSuccess = null,
  }) {
    return _then(_Initial(
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as FirebaseAuthException?,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      isSuccess: null == isSuccess
          ? _self.isSuccess
          : isSuccess // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
