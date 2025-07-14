// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_check_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BlocCheckListModel _$BlocCheckListModelFromJson(Map<String, dynamic> json) {
  return BlocCheckList.fromJson(json);
}

/// @nodoc
mixin _$BlocCheckListModel {
  String get id => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get completedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  /// Serializes this BlocCheckListModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BlocCheckListModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BlocCheckListModelCopyWith<BlocCheckListModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BlocCheckListModelCopyWith<$Res> {
  factory $BlocCheckListModelCopyWith(
          BlocCheckListModel value, $Res Function(BlocCheckListModel) then) =
      _$BlocCheckListModelCopyWithImpl<$Res, BlocCheckListModel>;
  @useResult
  $Res call(
      {String id,
      String content,
      int order,
      bool isCompleted,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? completedAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? deletedAt});
}

/// @nodoc
class _$BlocCheckListModelCopyWithImpl<$Res, $Val extends BlocCheckListModel>
    implements $BlocCheckListModelCopyWith<$Res> {
  _$BlocCheckListModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BlocCheckListModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? order = null,
    Object? isCompleted = null,
    Object? completedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BlocCheckListImplCopyWith<$Res>
    implements $BlocCheckListModelCopyWith<$Res> {
  factory _$$BlocCheckListImplCopyWith(
          _$BlocCheckListImpl value, $Res Function(_$BlocCheckListImpl) then) =
      __$$BlocCheckListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String content,
      int order,
      bool isCompleted,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? completedAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? deletedAt});
}

/// @nodoc
class __$$BlocCheckListImplCopyWithImpl<$Res>
    extends _$BlocCheckListModelCopyWithImpl<$Res, _$BlocCheckListImpl>
    implements _$$BlocCheckListImplCopyWith<$Res> {
  __$$BlocCheckListImplCopyWithImpl(
      _$BlocCheckListImpl _value, $Res Function(_$BlocCheckListImpl) _then)
      : super(_value, _then);

  /// Create a copy of BlocCheckListModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? order = null,
    Object? isCompleted = null,
    Object? completedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(_$BlocCheckListImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BlocCheckListImpl implements BlocCheckList {
  const _$BlocCheckListImpl(
      {required this.id,
      required this.content,
      required this.order,
      required this.isCompleted,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.completedAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      required this.createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.deletedAt});

  factory _$BlocCheckListImpl.fromJson(Map<String, dynamic> json) =>
      _$$BlocCheckListImplFromJson(json);

  @override
  final String id;
  @override
  final String content;
  @override
  final int order;
  @override
  final bool isCompleted;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? completedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'BlocCheckListModel(id: $id, content: $content, order: $order, isCompleted: $isCompleted, completedAt: $completedAt, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BlocCheckListImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, content, order, isCompleted,
      completedAt, createdAt, updatedAt, deletedAt);

  /// Create a copy of BlocCheckListModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BlocCheckListImplCopyWith<_$BlocCheckListImpl> get copyWith =>
      __$$BlocCheckListImplCopyWithImpl<_$BlocCheckListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BlocCheckListImplToJson(
      this,
    );
  }
}

abstract class BlocCheckList implements BlocCheckListModel {
  const factory BlocCheckList(
      {required final String id,
      required final String content,
      required final int order,
      required final bool isCompleted,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime? completedAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      required final DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime? updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime? deletedAt}) = _$BlocCheckListImpl;

  factory BlocCheckList.fromJson(Map<String, dynamic> json) =
      _$BlocCheckListImpl.fromJson;

  @override
  String get id;
  @override
  String get content;
  @override
  int get order;
  @override
  bool get isCompleted;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get completedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get deletedAt;

  /// Create a copy of BlocCheckListModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BlocCheckListImplCopyWith<_$BlocCheckListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
