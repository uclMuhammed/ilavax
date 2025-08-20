// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_plan_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserPlanSummary _$UserPlanSummaryFromJson(Map<String, dynamic> json) {
  return _UserPlanSummary.fromJson(json);
}

/// @nodoc
mixin _$UserPlanSummary {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get planId => throw _privateConstructorUsedError;
  List<String> get userIds => throw _privateConstructorUsedError;
  Map<String, String> get userPhotoURLs => throw _privateConstructorUsedError;
  bool get owner => throw _privateConstructorUsedError;
  bool get writer => throw _privateConstructorUsedError;
  bool get reader => throw _privateConstructorUsedError;
  bool get pinned => throw _privateConstructorUsedError;
  bool get archived => throw _privateConstructorUsedError;
  bool get trashed => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get trashedAt => throw _privateConstructorUsedError;

  /// Serializes this UserPlanSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserPlanSummaryCopyWith<UserPlanSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserPlanSummaryCopyWith<$Res> {
  factory $UserPlanSummaryCopyWith(
          UserPlanSummary value, $Res Function(UserPlanSummary) then) =
      _$UserPlanSummaryCopyWithImpl<$Res, UserPlanSummary>;
  @useResult
  $Res call(
      {String id,
      String title,
      String ownerId,
      String userId,
      String planId,
      List<String> userIds,
      Map<String, String> userPhotoURLs,
      bool owner,
      bool writer,
      bool reader,
      bool pinned,
      bool archived,
      bool trashed,
      int order,
      List<String> tags,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? trashedAt});
}

/// @nodoc
class _$UserPlanSummaryCopyWithImpl<$Res, $Val extends UserPlanSummary>
    implements $UserPlanSummaryCopyWith<$Res> {
  _$UserPlanSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? ownerId = null,
    Object? userId = null,
    Object? planId = null,
    Object? userIds = null,
    Object? userPhotoURLs = null,
    Object? owner = null,
    Object? writer = null,
    Object? reader = null,
    Object? pinned = null,
    Object? archived = null,
    Object? trashed = null,
    Object? order = null,
    Object? tags = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? trashedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      planId: null == planId
          ? _value.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _value.userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _value.userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      owner: null == owner
          ? _value.owner
          : owner // ignore: cast_nullable_to_non_nullable
              as bool,
      writer: null == writer
          ? _value.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as bool,
      reader: null == reader
          ? _value.reader
          : reader // ignore: cast_nullable_to_non_nullable
              as bool,
      pinned: null == pinned
          ? _value.pinned
          : pinned // ignore: cast_nullable_to_non_nullable
              as bool,
      archived: null == archived
          ? _value.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      trashed: null == trashed
          ? _value.trashed
          : trashed // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      trashedAt: freezed == trashedAt
          ? _value.trashedAt
          : trashedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserPlanSummaryImplCopyWith<$Res>
    implements $UserPlanSummaryCopyWith<$Res> {
  factory _$$UserPlanSummaryImplCopyWith(_$UserPlanSummaryImpl value,
          $Res Function(_$UserPlanSummaryImpl) then) =
      __$$UserPlanSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String ownerId,
      String userId,
      String planId,
      List<String> userIds,
      Map<String, String> userPhotoURLs,
      bool owner,
      bool writer,
      bool reader,
      bool pinned,
      bool archived,
      bool trashed,
      int order,
      List<String> tags,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? trashedAt});
}

/// @nodoc
class __$$UserPlanSummaryImplCopyWithImpl<$Res>
    extends _$UserPlanSummaryCopyWithImpl<$Res, _$UserPlanSummaryImpl>
    implements _$$UserPlanSummaryImplCopyWith<$Res> {
  __$$UserPlanSummaryImplCopyWithImpl(
      _$UserPlanSummaryImpl _value, $Res Function(_$UserPlanSummaryImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? ownerId = null,
    Object? userId = null,
    Object? planId = null,
    Object? userIds = null,
    Object? userPhotoURLs = null,
    Object? owner = null,
    Object? writer = null,
    Object? reader = null,
    Object? pinned = null,
    Object? archived = null,
    Object? trashed = null,
    Object? order = null,
    Object? tags = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? trashedAt = freezed,
  }) {
    return _then(_$UserPlanSummaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      planId: null == planId
          ? _value.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _value._userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _value._userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      owner: null == owner
          ? _value.owner
          : owner // ignore: cast_nullable_to_non_nullable
              as bool,
      writer: null == writer
          ? _value.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as bool,
      reader: null == reader
          ? _value.reader
          : reader // ignore: cast_nullable_to_non_nullable
              as bool,
      pinned: null == pinned
          ? _value.pinned
          : pinned // ignore: cast_nullable_to_non_nullable
              as bool,
      archived: null == archived
          ? _value.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      trashed: null == trashed
          ? _value.trashed
          : trashed // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      trashedAt: freezed == trashedAt
          ? _value.trashedAt
          : trashedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserPlanSummaryImpl implements _UserPlanSummary {
  const _$UserPlanSummaryImpl(
      {required this.id,
      required this.title,
      required this.ownerId,
      required this.userId,
      required this.planId,
      required final List<String> userIds,
      required final Map<String, String> userPhotoURLs,
      required this.owner,
      required this.writer,
      required this.reader,
      required this.pinned,
      required this.archived,
      required this.trashed,
      required this.order,
      required final List<String> tags,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required this.createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.trashedAt})
      : _userIds = userIds,
        _userPhotoURLs = userPhotoURLs,
        _tags = tags;

  factory _$UserPlanSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserPlanSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String ownerId;
  @override
  final String userId;
  @override
  final String planId;
  final List<String> _userIds;
  @override
  List<String> get userIds {
    if (_userIds is EqualUnmodifiableListView) return _userIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_userIds);
  }

  final Map<String, String> _userPhotoURLs;
  @override
  Map<String, String> get userPhotoURLs {
    if (_userPhotoURLs is EqualUnmodifiableMapView) return _userPhotoURLs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_userPhotoURLs);
  }

  @override
  final bool owner;
  @override
  final bool writer;
  @override
  final bool reader;
  @override
  final bool pinned;
  @override
  final bool archived;
  @override
  final bool trashed;
  @override
  final int order;
  final List<String> _tags;
  @override
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? trashedAt;

  @override
  String toString() {
    return 'UserPlanSummary(id: $id, title: $title, ownerId: $ownerId, userId: $userId, planId: $planId, userIds: $userIds, userPhotoURLs: $userPhotoURLs, owner: $owner, writer: $writer, reader: $reader, pinned: $pinned, archived: $archived, trashed: $trashed, order: $order, tags: $tags, createdAt: $createdAt, updatedAt: $updatedAt, trashedAt: $trashedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserPlanSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.planId, planId) || other.planId == planId) &&
            const DeepCollectionEquality().equals(other._userIds, _userIds) &&
            const DeepCollectionEquality()
                .equals(other._userPhotoURLs, _userPhotoURLs) &&
            (identical(other.owner, owner) || other.owner == owner) &&
            (identical(other.writer, writer) || other.writer == writer) &&
            (identical(other.reader, reader) || other.reader == reader) &&
            (identical(other.pinned, pinned) || other.pinned == pinned) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.trashed, trashed) || other.trashed == trashed) &&
            (identical(other.order, order) || other.order == order) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.trashedAt, trashedAt) ||
                other.trashedAt == trashedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      ownerId,
      userId,
      planId,
      const DeepCollectionEquality().hash(_userIds),
      const DeepCollectionEquality().hash(_userPhotoURLs),
      owner,
      writer,
      reader,
      pinned,
      archived,
      trashed,
      order,
      const DeepCollectionEquality().hash(_tags),
      createdAt,
      updatedAt,
      trashedAt);

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserPlanSummaryImplCopyWith<_$UserPlanSummaryImpl> get copyWith =>
      __$$UserPlanSummaryImplCopyWithImpl<_$UserPlanSummaryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserPlanSummaryImplToJson(
      this,
    );
  }
}

abstract class _UserPlanSummary implements UserPlanSummary {
  const factory _UserPlanSummary(
      {required final String id,
      required final String title,
      required final String ownerId,
      required final String userId,
      required final String planId,
      required final List<String> userIds,
      required final Map<String, String> userPhotoURLs,
      required final bool owner,
      required final bool writer,
      required final bool reader,
      required final bool pinned,
      required final bool archived,
      required final bool trashed,
      required final int order,
      required final List<String> tags,
      @JsonKey(
          fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
      required final DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime? updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime? trashedAt}) = _$UserPlanSummaryImpl;

  factory _UserPlanSummary.fromJson(Map<String, dynamic> json) =
      _$UserPlanSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get ownerId;
  @override
  String get userId;
  @override
  String get planId;
  @override
  List<String> get userIds;
  @override
  Map<String, String> get userPhotoURLs;
  @override
  bool get owner;
  @override
  bool get writer;
  @override
  bool get reader;
  @override
  bool get pinned;
  @override
  bool get archived;
  @override
  bool get trashed;
  @override
  int get order;
  @override
  List<String> get tags;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get trashedAt;

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserPlanSummaryImplCopyWith<_$UserPlanSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
