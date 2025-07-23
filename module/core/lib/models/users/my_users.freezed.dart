// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_users.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MyUsers _$MyUsersFromJson(Map<String, dynamic> json) {
  return _MyUsers.fromJson(json);
}

/// @nodoc
mixin _$MyUsers {
  String get uid => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String get photoURL => throw _privateConstructorUsedError;
  List<String> get planIds => throw _privateConstructorUsedError;
  int get planCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get lastLogin => throw _privateConstructorUsedError;

  /// Serializes this MyUsers to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MyUsers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MyUsersCopyWith<MyUsers> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyUsersCopyWith<$Res> {
  factory $MyUsersCopyWith(MyUsers value, $Res Function(MyUsers) then) =
      _$MyUsersCopyWithImpl<$Res, MyUsers>;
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
class _$MyUsersCopyWithImpl<$Res, $Val extends MyUsers>
    implements $MyUsersCopyWith<$Res> {
  _$MyUsersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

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
    return _then(_value.copyWith(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      photoURL: null == photoURL
          ? _value.photoURL
          : photoURL // ignore: cast_nullable_to_non_nullable
              as String,
      planIds: null == planIds
          ? _value.planIds
          : planIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      planCount: null == planCount
          ? _value.planCount
          : planCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastLogin: null == lastLogin
          ? _value.lastLogin
          : lastLogin // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MyUsersImplCopyWith<$Res> implements $MyUsersCopyWith<$Res> {
  factory _$$MyUsersImplCopyWith(
          _$MyUsersImpl value, $Res Function(_$MyUsersImpl) then) =
      __$$MyUsersImplCopyWithImpl<$Res>;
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
class __$$MyUsersImplCopyWithImpl<$Res>
    extends _$MyUsersCopyWithImpl<$Res, _$MyUsersImpl>
    implements _$$MyUsersImplCopyWith<$Res> {
  __$$MyUsersImplCopyWithImpl(
      _$MyUsersImpl _value, $Res Function(_$MyUsersImpl) _then)
      : super(_value, _then);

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
    return _then(_$MyUsersImpl(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      photoURL: null == photoURL
          ? _value.photoURL
          : photoURL // ignore: cast_nullable_to_non_nullable
              as String,
      planIds: null == planIds
          ? _value._planIds
          : planIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      planCount: null == planCount
          ? _value.planCount
          : planCount // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastLogin: null == lastLogin
          ? _value.lastLogin
          : lastLogin // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MyUsersImpl with DiagnosticableTreeMixin implements _MyUsers {
  const _$MyUsersImpl(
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

  factory _$MyUsersImpl.fromJson(Map<String, dynamic> json) =>
      _$$MyUsersImplFromJson(json);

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

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MyUsers(uid: $uid, email: $email, displayName: $displayName, photoURL: $photoURL, planIds: $planIds, planCount: $planCount, createdAt: $createdAt, updatedAt: $updatedAt, lastLogin: $lastLogin)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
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
            other is _$MyUsersImpl &&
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

  /// Create a copy of MyUsers
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MyUsersImplCopyWith<_$MyUsersImpl> get copyWith =>
      __$$MyUsersImplCopyWithImpl<_$MyUsersImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MyUsersImplToJson(
      this,
    );
  }
}

abstract class _MyUsers implements MyUsers {
  const factory _MyUsers(
      {required final String uid,
      required final String email,
      required final String displayName,
      required final String photoURL,
      required final List<String> planIds,
      required final int planCount,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required final DateTime createdAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required final DateTime updatedAt,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required final DateTime lastLogin}) = _$MyUsersImpl;

  factory _MyUsers.fromJson(Map<String, dynamic> json) = _$MyUsersImpl.fromJson;

  @override
  String get uid;
  @override
  String get email;
  @override
  String get displayName;
  @override
  String get photoURL;
  @override
  List<String> get planIds;
  @override
  int get planCount;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get lastLogin;

  /// Create a copy of MyUsers
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MyUsersImplCopyWith<_$MyUsersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
