// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_users.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MyUsers implements DiagnosticableTreeMixin {
  String get uid;
  String get email;
  String get displayName;
  String get photoURL;
  List<String> get planIds;
  int get planCount;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get createdAt;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get updatedAt;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get lastLogin;

  /// Create a copy of MyUsers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MyUsersCopyWith<MyUsers> get copyWith =>
      _$MyUsersCopyWithImpl<MyUsers>(this as MyUsers, _$identity);

  /// Serializes this MyUsers to a JSON map.
  Map<String, dynamic> toJson();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'MyUsers'))
      ..add(DiagnosticsProperty('uid', uid))
      ..add(DiagnosticsProperty('email', email))
      ..add(DiagnosticsProperty('displayName', displayName))
      ..add(DiagnosticsProperty('photoURL', photoURL))
      ..add(DiagnosticsProperty('planIds', planIds))
      ..add(DiagnosticsProperty('planCount', planCount))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('lastLogin', lastLogin));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MyUsers &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoURL, photoURL) ||
                other.photoURL == photoURL) &&
            const DeepCollectionEquality().equals(other.planIds, planIds) &&
            (identical(other.planCount, planCount) ||
                other.planCount == planCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.lastLogin, lastLogin) ||
                other.lastLogin == lastLogin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uid,
      email,
      displayName,
      photoURL,
      const DeepCollectionEquality().hash(planIds),
      planCount,
      createdAt,
      updatedAt,
      lastLogin);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MyUsers(uid: $uid, email: $email, displayName: $displayName, photoURL: $photoURL, planIds: $planIds, planCount: $planCount, createdAt: $createdAt, updatedAt: $updatedAt, lastLogin: $lastLogin)';
  }
}

/// @nodoc
abstract mixin class $MyUsersCopyWith<$Res> {
  factory $MyUsersCopyWith(MyUsers value, $Res Function(MyUsers) _then) =
      _$MyUsersCopyWithImpl;
  @useResult
  $Res call(
      {String uid,
      String email,
      String displayName,
      String photoURL,
      List<String> planIds,
      int planCount,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime createdAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime updatedAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime lastLogin});
}

/// @nodoc
class _$MyUsersCopyWithImpl<$Res> implements $MyUsersCopyWith<$Res> {
  _$MyUsersCopyWithImpl(this._self, this._then);

  final MyUsers _self;
  final $Res Function(MyUsers) _then;

  /// Create a copy of MyUsers
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? email = null,
    Object? displayName = null,
    Object? photoURL = null,
    Object? planIds = null,
    Object? planCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? lastLogin = null,
  }) {
    return _then(_self.copyWith(
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      photoURL: null == photoURL
          ? _self.photoURL
          : photoURL // ignore: cast_nullable_to_non_nullable
              as String,
      planIds: null == planIds
          ? _self.planIds
          : planIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      planCount: null == planCount
          ? _self.planCount
          : planCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastLogin: null == lastLogin
          ? _self.lastLogin
          : lastLogin // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [MyUsers].
extension MyUsersPatterns on MyUsers {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_MyUsers value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MyUsers() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_MyUsers value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MyUsers():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_MyUsers value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MyUsers() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String uid,
            String email,
            String displayName,
            String photoURL,
            List<String> planIds,
            int planCount,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime createdAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime updatedAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime lastLogin)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MyUsers() when $default != null:
        return $default(
            _that.uid,
            _that.email,
            _that.displayName,
            _that.photoURL,
            _that.planIds,
            _that.planCount,
            _that.createdAt,
            _that.updatedAt,
            _that.lastLogin);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            String uid,
            String email,
            String displayName,
            String photoURL,
            List<String> planIds,
            int planCount,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime createdAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime updatedAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime lastLogin)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MyUsers():
        return $default(
            _that.uid,
            _that.email,
            _that.displayName,
            _that.photoURL,
            _that.planIds,
            _that.planCount,
            _that.createdAt,
            _that.updatedAt,
            _that.lastLogin);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String uid,
            String email,
            String displayName,
            String photoURL,
            List<String> planIds,
            int planCount,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime createdAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime updatedAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime lastLogin)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MyUsers() when $default != null:
        return $default(
            _that.uid,
            _that.email,
            _that.displayName,
            _that.photoURL,
            _that.planIds,
            _that.planCount,
            _that.createdAt,
            _that.updatedAt,
            _that.lastLogin);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MyUsers with DiagnosticableTreeMixin implements MyUsers {
  const _MyUsers(
      {required this.uid,
      required this.email,
      required this.displayName,
      required this.photoURL,
      required final List<String> planIds,
      required this.planCount,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required this.createdAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required this.updatedAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required this.lastLogin})
      : _planIds = planIds;
  factory _MyUsers.fromJson(Map<String, dynamic> json) =>
      _$MyUsersFromJson(json);

  @override
  final String uid;
  @override
  final String email;
  @override
  final String displayName;
  @override
  final String photoURL;
  final List<String> _planIds;
  @override
  List<String> get planIds {
    if (_planIds is EqualUnmodifiableListView) return _planIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_planIds);
  }

  @override
  final int planCount;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  final DateTime updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  final DateTime lastLogin;

  /// Create a copy of MyUsers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MyUsersCopyWith<_MyUsers> get copyWith =>
      __$MyUsersCopyWithImpl<_MyUsers>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MyUsersToJson(
      this,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
      ..add(DiagnosticsProperty('type', 'MyUsers'))
      ..add(DiagnosticsProperty('uid', uid))
      ..add(DiagnosticsProperty('email', email))
      ..add(DiagnosticsProperty('displayName', displayName))
      ..add(DiagnosticsProperty('photoURL', photoURL))
      ..add(DiagnosticsProperty('planIds', planIds))
      ..add(DiagnosticsProperty('planCount', planCount))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('lastLogin', lastLogin));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MyUsers &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.photoURL, photoURL) ||
                other.photoURL == photoURL) &&
            const DeepCollectionEquality().equals(other._planIds, _planIds) &&
            (identical(other.planCount, planCount) ||
                other.planCount == planCount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.lastLogin, lastLogin) ||
                other.lastLogin == lastLogin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uid,
      email,
      displayName,
      photoURL,
      const DeepCollectionEquality().hash(_planIds),
      planCount,
      createdAt,
      updatedAt,
      lastLogin);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MyUsers(uid: $uid, email: $email, displayName: $displayName, photoURL: $photoURL, planIds: $planIds, planCount: $planCount, createdAt: $createdAt, updatedAt: $updatedAt, lastLogin: $lastLogin)';
  }
}

/// @nodoc
abstract mixin class _$MyUsersCopyWith<$Res> implements $MyUsersCopyWith<$Res> {
  factory _$MyUsersCopyWith(_MyUsers value, $Res Function(_MyUsers) _then) =
      __$MyUsersCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String uid,
      String email,
      String displayName,
      String photoURL,
      List<String> planIds,
      int planCount,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime createdAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime updatedAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime lastLogin});
}

/// @nodoc
class __$MyUsersCopyWithImpl<$Res> implements _$MyUsersCopyWith<$Res> {
  __$MyUsersCopyWithImpl(this._self, this._then);

  final _MyUsers _self;
  final $Res Function(_MyUsers) _then;

  /// Create a copy of MyUsers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? uid = null,
    Object? email = null,
    Object? displayName = null,
    Object? photoURL = null,
    Object? planIds = null,
    Object? planCount = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? lastLogin = null,
  }) {
    return _then(_MyUsers(
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      photoURL: null == photoURL
          ? _self.photoURL
          : photoURL // ignore: cast_nullable_to_non_nullable
              as String,
      planIds: null == planIds
          ? _self._planIds
          : planIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      planCount: null == planCount
          ? _self.planCount
          : planCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastLogin: null == lastLogin
          ? _self.lastLogin
          : lastLogin // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
