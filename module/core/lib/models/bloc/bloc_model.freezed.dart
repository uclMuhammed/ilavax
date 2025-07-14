// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bloc_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Bloc _$BlocFromJson(Map<String, dynamic> json) {
  return BlocList.fromJson(json);
}

/// @nodoc
mixin _$Bloc {
  String get id => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  List<BlocCheckListModel> get contentList =>
      throw _privateConstructorUsedError;
  List<Messages> get messages => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this Bloc to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BlocCopyWith<Bloc> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BlocCopyWith<$Res> {
  factory $BlocCopyWith(Bloc value, $Res Function(Bloc) then) =
      _$BlocCopyWithImpl<$Res, Bloc>;
  @useResult
  $Res call(
      {String id,
      String? title,
      List<BlocCheckListModel> contentList,
      List<Messages> messages,
      bool isCompleted,
      int order,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      DateTime updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? completedAt});
}

/// @nodoc
class _$BlocCopyWithImpl<$Res, $Val extends Bloc>
    implements $BlocCopyWith<$Res> {
  _$BlocCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = freezed,
    Object? contentList = null,
    Object? messages = null,
    Object? isCompleted = null,
    Object? order = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      contentList: null == contentList
          ? _value.contentList
          : contentList // ignore: cast_nullable_to_non_nullable
              as List<BlocCheckListModel>,
      messages: null == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<Messages>,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BlocListImplCopyWith<$Res> implements $BlocCopyWith<$Res> {
  factory _$$BlocListImplCopyWith(
          _$BlocListImpl value, $Res Function(_$BlocListImpl) then) =
      __$$BlocListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? title,
      List<BlocCheckListModel> contentList,
      List<Messages> messages,
      bool isCompleted,
      int order,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      DateTime updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      DateTime? completedAt});
}

/// @nodoc
class __$$BlocListImplCopyWithImpl<$Res>
    extends _$BlocCopyWithImpl<$Res, _$BlocListImpl>
    implements _$$BlocListImplCopyWith<$Res> {
  __$$BlocListImplCopyWithImpl(
      _$BlocListImpl _value, $Res Function(_$BlocListImpl) _then)
      : super(_value, _then);

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = freezed,
    Object? contentList = null,
    Object? messages = null,
    Object? isCompleted = null,
    Object? order = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? completedAt = freezed,
  }) {
    return _then(_$BlocListImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      contentList: null == contentList
          ? _value._contentList
          : contentList // ignore: cast_nullable_to_non_nullable
              as List<BlocCheckListModel>,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<Messages>,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BlocListImpl with DiagnosticableTreeMixin implements BlocList {
  const _$BlocListImpl(
      {required this.id,
      required this.title,
      required final List<BlocCheckListModel> contentList,
      required final List<Messages> messages,
      required this.isCompleted,
      required this.order,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      required this.createdAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      required this.updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required this.completedAt})
      : _contentList = contentList,
        _messages = messages;

  factory _$BlocListImpl.fromJson(Map<String, dynamic> json) =>
      _$$BlocListImplFromJson(json);

  @override
  final String id;
  @override
  final String? title;
  final List<BlocCheckListModel> _contentList;
  @override
  List<BlocCheckListModel> get contentList {
    if (_contentList is EqualUnmodifiableListView) return _contentList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contentList);
  }

  final List<Messages> _messages;
  @override
  List<Messages> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  final bool isCompleted;
  @override
  final int order;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  final DateTime createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  final DateTime updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime? completedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Bloc(id: $id, title: $title, contentList: $contentList, messages: $messages, isCompleted: $isCompleted, order: $order, createdAt: $createdAt, updatedAt: $updatedAt, completedAt: $completedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Bloc'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('title', title))
      ..add(DiagnosticsProperty('contentList', contentList))
      ..add(DiagnosticsProperty('messages', messages))
      ..add(DiagnosticsProperty('isCompleted', isCompleted))
      ..add(DiagnosticsProperty('order', order))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('completedAt', completedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BlocListImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality()
                .equals(other._contentList, _contentList) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      const DeepCollectionEquality().hash(_contentList),
      const DeepCollectionEquality().hash(_messages),
      isCompleted,
      order,
      createdAt,
      updatedAt,
      completedAt);

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BlocListImplCopyWith<_$BlocListImpl> get copyWith =>
      __$$BlocListImplCopyWithImpl<_$BlocListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BlocListImplToJson(
      this,
    );
  }
}

abstract class BlocList implements Bloc {
  const factory BlocList(
      {required final String id,
      required final String? title,
      required final List<BlocCheckListModel> contentList,
      required final List<Messages> messages,
      required final bool isCompleted,
      required final int order,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      required final DateTime createdAt,
      @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
      required final DateTime updatedAt,
      @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
      required final DateTime? completedAt}) = _$BlocListImpl;

  factory BlocList.fromJson(Map<String, dynamic> json) =
      _$BlocListImpl.fromJson;

  @override
  String get id;
  @override
  String? get title;
  @override
  List<BlocCheckListModel> get contentList;
  @override
  List<Messages> get messages;
  @override
  bool get isCompleted;
  @override
  int get order;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get updatedAt;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get completedAt;

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BlocListImplCopyWith<_$BlocListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
