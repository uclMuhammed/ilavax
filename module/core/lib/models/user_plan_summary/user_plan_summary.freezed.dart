// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_plan_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserPlanSummary {
  String get id;
  String get title;
  String get ownerId;
  String get userId;
  String get planId;
  List<String> get userIds;
  Map<String, String> get userPhotoURLs;
  bool get owner;
  bool get writer;
  bool get reader;
  bool get pinned;
  bool get archived;
  bool get trashed;
  int get order;
  List<String> get tags;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJsonNonNull)
  DateTime get createdAt;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get trashedAt;

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserPlanSummaryCopyWith<UserPlanSummary> get copyWith =>
      _$UserPlanSummaryCopyWithImpl<UserPlanSummary>(
          this as UserPlanSummary, _$identity);

  /// Serializes this UserPlanSummary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserPlanSummary &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.planId, planId) || other.planId == planId) &&
            const DeepCollectionEquality().equals(other.userIds, userIds) &&
            const DeepCollectionEquality()
                .equals(other.userPhotoURLs, userPhotoURLs) &&
            (identical(other.owner, owner) || other.owner == owner) &&
            (identical(other.writer, writer) || other.writer == writer) &&
            (identical(other.reader, reader) || other.reader == reader) &&
            (identical(other.pinned, pinned) || other.pinned == pinned) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.trashed, trashed) || other.trashed == trashed) &&
            (identical(other.order, order) || other.order == order) &&
            const DeepCollectionEquality().equals(other.tags, tags) &&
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
      const DeepCollectionEquality().hash(userIds),
      const DeepCollectionEquality().hash(userPhotoURLs),
      owner,
      writer,
      reader,
      pinned,
      archived,
      trashed,
      order,
      const DeepCollectionEquality().hash(tags),
      createdAt,
      updatedAt,
      trashedAt);

  @override
  String toString() {
    return 'UserPlanSummary(id: $id, title: $title, ownerId: $ownerId, userId: $userId, planId: $planId, userIds: $userIds, userPhotoURLs: $userPhotoURLs, owner: $owner, writer: $writer, reader: $reader, pinned: $pinned, archived: $archived, trashed: $trashed, order: $order, tags: $tags, createdAt: $createdAt, updatedAt: $updatedAt, trashedAt: $trashedAt)';
  }
}

/// @nodoc
abstract mixin class $UserPlanSummaryCopyWith<$Res> {
  factory $UserPlanSummaryCopyWith(
          UserPlanSummary value, $Res Function(UserPlanSummary) _then) =
      _$UserPlanSummaryCopyWithImpl;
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
class _$UserPlanSummaryCopyWithImpl<$Res>
    implements $UserPlanSummaryCopyWith<$Res> {
  _$UserPlanSummaryCopyWithImpl(this._self, this._then);

  final UserPlanSummary _self;
  final $Res Function(UserPlanSummary) _then;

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
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _self.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      planId: null == planId
          ? _self.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _self.userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _self.userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      owner: null == owner
          ? _self.owner
          : owner // ignore: cast_nullable_to_non_nullable
              as bool,
      writer: null == writer
          ? _self.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as bool,
      reader: null == reader
          ? _self.reader
          : reader // ignore: cast_nullable_to_non_nullable
              as bool,
      pinned: null == pinned
          ? _self.pinned
          : pinned // ignore: cast_nullable_to_non_nullable
              as bool,
      archived: null == archived
          ? _self.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      trashed: null == trashed
          ? _self.trashed
          : trashed // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _self.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      trashedAt: freezed == trashedAt
          ? _self.trashedAt
          : trashedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserPlanSummary].
extension UserPlanSummaryPatterns on UserPlanSummary {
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
    TResult Function(_UserPlanSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserPlanSummary() when $default != null:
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
    TResult Function(_UserPlanSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPlanSummary():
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
    TResult? Function(_UserPlanSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPlanSummary() when $default != null:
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
            String id,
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
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime createdAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? updatedAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? trashedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserPlanSummary() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.ownerId,
            _that.userId,
            _that.planId,
            _that.userIds,
            _that.userPhotoURLs,
            _that.owner,
            _that.writer,
            _that.reader,
            _that.pinned,
            _that.archived,
            _that.trashed,
            _that.order,
            _that.tags,
            _that.createdAt,
            _that.updatedAt,
            _that.trashedAt);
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
            String id,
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
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime createdAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? updatedAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? trashedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPlanSummary():
        return $default(
            _that.id,
            _that.title,
            _that.ownerId,
            _that.userId,
            _that.planId,
            _that.userIds,
            _that.userPhotoURLs,
            _that.owner,
            _that.writer,
            _that.reader,
            _that.pinned,
            _that.archived,
            _that.trashed,
            _that.order,
            _that.tags,
            _that.createdAt,
            _that.updatedAt,
            _that.trashedAt);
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
            String id,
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
                fromJson: _dateTimeFromJsonNonNull,
                toJson: _dateTimeToJsonNonNull)
            DateTime createdAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? updatedAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? trashedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserPlanSummary() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.ownerId,
            _that.userId,
            _that.planId,
            _that.userIds,
            _that.userPhotoURLs,
            _that.owner,
            _that.writer,
            _that.reader,
            _that.pinned,
            _that.archived,
            _that.trashed,
            _that.order,
            _that.tags,
            _that.createdAt,
            _that.updatedAt,
            _that.trashedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserPlanSummary implements UserPlanSummary {
  const _UserPlanSummary(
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
  factory _UserPlanSummary.fromJson(Map<String, dynamic> json) =>
      _$UserPlanSummaryFromJson(json);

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

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserPlanSummaryCopyWith<_UserPlanSummary> get copyWith =>
      __$UserPlanSummaryCopyWithImpl<_UserPlanSummary>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserPlanSummaryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserPlanSummary &&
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

  @override
  String toString() {
    return 'UserPlanSummary(id: $id, title: $title, ownerId: $ownerId, userId: $userId, planId: $planId, userIds: $userIds, userPhotoURLs: $userPhotoURLs, owner: $owner, writer: $writer, reader: $reader, pinned: $pinned, archived: $archived, trashed: $trashed, order: $order, tags: $tags, createdAt: $createdAt, updatedAt: $updatedAt, trashedAt: $trashedAt)';
  }
}

/// @nodoc
abstract mixin class _$UserPlanSummaryCopyWith<$Res>
    implements $UserPlanSummaryCopyWith<$Res> {
  factory _$UserPlanSummaryCopyWith(
          _UserPlanSummary value, $Res Function(_UserPlanSummary) _then) =
      __$UserPlanSummaryCopyWithImpl;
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
class __$UserPlanSummaryCopyWithImpl<$Res>
    implements _$UserPlanSummaryCopyWith<$Res> {
  __$UserPlanSummaryCopyWithImpl(this._self, this._then);

  final _UserPlanSummary _self;
  final $Res Function(_UserPlanSummary) _then;

  /// Create a copy of UserPlanSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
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
    return _then(_UserPlanSummary(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      ownerId: null == ownerId
          ? _self.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      planId: null == planId
          ? _self.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _self._userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _self._userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      owner: null == owner
          ? _self.owner
          : owner // ignore: cast_nullable_to_non_nullable
              as bool,
      writer: null == writer
          ? _self.writer
          : writer // ignore: cast_nullable_to_non_nullable
              as bool,
      reader: null == reader
          ? _self.reader
          : reader // ignore: cast_nullable_to_non_nullable
              as bool,
      pinned: null == pinned
          ? _self.pinned
          : pinned // ignore: cast_nullable_to_non_nullable
              as bool,
      archived: null == archived
          ? _self.archived
          : archived // ignore: cast_nullable_to_non_nullable
              as bool,
      trashed: null == trashed
          ? _self.trashed
          : trashed // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      tags: null == tags
          ? _self._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      trashedAt: freezed == trashedAt
          ? _self.trashedAt
          : trashedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
