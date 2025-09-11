// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plans_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
PlansModel _$PlansModelFromJson(Map<String, dynamic> json) {
  return _Plans.fromJson(json);
}

/// @nodoc
mixin _$PlansModel {
  String get id;
  String get title;
  String get ownerId;
  List<String> get userIds;
  Map<String, String> get userPhotoURLs;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
  DateTime? get createdAt;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of PlansModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlansModelCopyWith<PlansModel> get copyWith =>
      _$PlansModelCopyWithImpl<PlansModel>(this as PlansModel, _$identity);

  /// Serializes this PlansModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlansModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            const DeepCollectionEquality().equals(other.userIds, userIds) &&
            const DeepCollectionEquality()
                .equals(other.userPhotoURLs, userPhotoURLs) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      ownerId,
      const DeepCollectionEquality().hash(userIds),
      const DeepCollectionEquality().hash(userPhotoURLs),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PlansModel(id: $id, title: $title, ownerId: $ownerId, userIds: $userIds, userPhotoURLs: $userPhotoURLs, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $PlansModelCopyWith<$Res> {
  factory $PlansModelCopyWith(
          PlansModel value, $Res Function(PlansModel) _then) =
      _$PlansModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String ownerId,
      List<String> userIds,
      Map<String, String> userPhotoURLs,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
      DateTime? createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? updatedAt});
}

/// @nodoc
class _$PlansModelCopyWithImpl<$Res> implements $PlansModelCopyWith<$Res> {
  _$PlansModelCopyWithImpl(this._self, this._then);

  final PlansModel _self;
  final $Res Function(PlansModel) _then;

  /// Create a copy of PlansModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? ownerId = null,
    Object? userIds = null,
    Object? userPhotoURLs = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
      userIds: null == userIds
          ? _self.userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _self.userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PlansModel].
extension PlansModelPatterns on PlansModel {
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
    TResult Function(_Plans value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Plans() when $default != null:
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
    TResult Function(_Plans value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plans():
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
    TResult? Function(_Plans value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plans() when $default != null:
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
            List<String> userIds,
            Map<String, String> userPhotoURLs,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
            DateTime? createdAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Plans() when $default != null:
        return $default(_that.id, _that.title, _that.ownerId, _that.userIds,
            _that.userPhotoURLs, _that.createdAt, _that.updatedAt);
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
            List<String> userIds,
            Map<String, String> userPhotoURLs,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
            DateTime? createdAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plans():
        return $default(_that.id, _that.title, _that.ownerId, _that.userIds,
            _that.userPhotoURLs, _that.createdAt, _that.updatedAt);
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
            List<String> userIds,
            Map<String, String> userPhotoURLs,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
            DateTime? createdAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Plans() when $default != null:
        return $default(_that.id, _that.title, _that.ownerId, _that.userIds,
            _that.userPhotoURLs, _that.createdAt, _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Plans implements PlansModel {
  const _Plans(
      {required this.id,
      required this.title,
      required this.ownerId,
      required final List<String> userIds,
      required final Map<String, String> userPhotoURLs,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
      required this.createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.updatedAt})
      : _userIds = userIds,
        _userPhotoURLs = userPhotoURLs;
  factory _Plans.fromJson(Map<String, dynamic> json) => _$PlansFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String ownerId;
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
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? updatedAt;

  /// Create a copy of PlansModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlansCopyWith<_Plans> get copyWith =>
      __$PlansCopyWithImpl<_Plans>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PlansToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Plans &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            const DeepCollectionEquality().equals(other._userIds, _userIds) &&
            const DeepCollectionEquality()
                .equals(other._userPhotoURLs, _userPhotoURLs) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      ownerId,
      const DeepCollectionEquality().hash(_userIds),
      const DeepCollectionEquality().hash(_userPhotoURLs),
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'PlansModel(id: $id, title: $title, ownerId: $ownerId, userIds: $userIds, userPhotoURLs: $userPhotoURLs, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$PlansCopyWith<$Res>
    implements $PlansModelCopyWith<$Res> {
  factory _$PlansCopyWith(_Plans value, $Res Function(_Plans) _then) =
      __$PlansCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String ownerId,
      List<String> userIds,
      Map<String, String> userPhotoURLs,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
      DateTime? createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? updatedAt});
}

/// @nodoc
class __$PlansCopyWithImpl<$Res> implements _$PlansCopyWith<$Res> {
  __$PlansCopyWithImpl(this._self, this._then);

  final _Plans _self;
  final $Res Function(_Plans) _then;

  /// Create a copy of PlansModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? ownerId = null,
    Object? userIds = null,
    Object? userPhotoURLs = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_Plans(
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
      userIds: null == userIds
          ? _self._userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _self._userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
