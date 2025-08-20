// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plans_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlansModel _$PlansModelFromJson(Map<String, dynamic> json) {
  return _Plans.fromJson(json);
}

/// @nodoc
mixin _$PlansModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  List<String> get userIds => throw _privateConstructorUsedError;
  Map<String, String> get userPhotoURLs => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PlansModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlansModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlansModelCopyWith<PlansModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlansModelCopyWith<$Res> {
  factory $PlansModelCopyWith(
          PlansModel value, $Res Function(PlansModel) then) =
      _$PlansModelCopyWithImpl<$Res, PlansModel>;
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
class _$PlansModelCopyWithImpl<$Res, $Val extends PlansModel>
    implements $PlansModelCopyWith<$Res> {
  _$PlansModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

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
      userIds: null == userIds
          ? _value.userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _value.userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlansImplCopyWith<$Res> implements $PlansModelCopyWith<$Res> {
  factory _$$PlansImplCopyWith(
          _$PlansImpl value, $Res Function(_$PlansImpl) then) =
      __$$PlansImplCopyWithImpl<$Res>;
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
class __$$PlansImplCopyWithImpl<$Res>
    extends _$PlansModelCopyWithImpl<$Res, _$PlansImpl>
    implements _$$PlansImplCopyWith<$Res> {
  __$$PlansImplCopyWithImpl(
      _$PlansImpl _value, $Res Function(_$PlansImpl) _then)
      : super(_value, _then);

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
    return _then(_$PlansImpl(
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
      userIds: null == userIds
          ? _value._userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      userPhotoURLs: null == userPhotoURLs
          ? _value._userPhotoURLs
          : userPhotoURLs // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlansImpl implements _Plans {
  const _$PlansImpl(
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

  factory _$PlansImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlansImplFromJson(json);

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

  @override
  String toString() {
    return 'PlansModel(id: $id, title: $title, ownerId: $ownerId, userIds: $userIds, userPhotoURLs: $userPhotoURLs, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlansImpl &&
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

  /// Create a copy of PlansModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlansImplCopyWith<_$PlansImpl> get copyWith =>
      __$$PlansImplCopyWithImpl<_$PlansImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlansImplToJson(
      this,
    );
  }
}

abstract class _Plans implements PlansModel {
  const factory _Plans(
      {required final String id,
      required final String title,
      required final String ownerId,
      required final List<String> userIds,
      required final Map<String, String> userPhotoURLs,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
      required final DateTime? createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime? updatedAt}) = _$PlansImpl;

  factory _Plans.fromJson(Map<String, dynamic> json) = _$PlansImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get ownerId;
  @override
  List<String> get userIds;
  @override
  Map<String, String> get userPhotoURLs;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeFromJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt;

  /// Create a copy of PlansModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlansImplCopyWith<_$PlansImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
