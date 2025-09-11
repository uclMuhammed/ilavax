// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bloc_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
Bloc _$BlocFromJson(Map<String, dynamic> json) {
  return BlocList.fromJson(json);
}

/// @nodoc
mixin _$Bloc implements DiagnosticableTreeMixin {
  String get id;
  String? get title;
  List<BlocCheckListModel> get contentList;
  List<Messages> get messages;
  bool get isCompleted;
  int get order;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get createdAt;
  @JsonKey(fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
  DateTime get updatedAt;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime? get completedAt;

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlocCopyWith<Bloc> get copyWith =>
      _$BlocCopyWithImpl<Bloc>(this as Bloc, _$identity);

  /// Serializes this Bloc to a JSON map.
  Map<String, dynamic> toJson();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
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
            other is Bloc &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality()
                .equals(other.contentList, contentList) &&
            const DeepCollectionEquality().equals(other.messages, messages) &&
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
      const DeepCollectionEquality().hash(contentList),
      const DeepCollectionEquality().hash(messages),
      isCompleted,
      order,
      createdAt,
      updatedAt,
      completedAt);

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Bloc(id: $id, title: $title, contentList: $contentList, messages: $messages, isCompleted: $isCompleted, order: $order, createdAt: $createdAt, updatedAt: $updatedAt, completedAt: $completedAt)';
  }
}

/// @nodoc
abstract mixin class $BlocCopyWith<$Res> {
  factory $BlocCopyWith(Bloc value, $Res Function(Bloc) _then) =
      _$BlocCopyWithImpl;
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
class _$BlocCopyWithImpl<$Res> implements $BlocCopyWith<$Res> {
  _$BlocCopyWithImpl(this._self, this._then);

  final Bloc _self;
  final $Res Function(Bloc) _then;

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
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      contentList: null == contentList
          ? _self.contentList
          : contentList // ignore: cast_nullable_to_non_nullable
              as List<BlocCheckListModel>,
      messages: null == messages
          ? _self.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<Messages>,
      isCompleted: null == isCompleted
          ? _self.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// Adds pattern-matching-related methods to [Bloc].
extension BlocPatterns on Bloc {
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
    TResult Function(BlocList value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BlocList() when $default != null:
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
    TResult Function(BlocList value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case BlocList():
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
    TResult? Function(BlocList value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case BlocList() when $default != null:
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
            String? title,
            List<BlocCheckListModel> contentList,
            List<Messages> messages,
            bool isCompleted,
            int order,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
            DateTime createdAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
            DateTime updatedAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? completedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case BlocList() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.contentList,
            _that.messages,
            _that.isCompleted,
            _that.order,
            _that.createdAt,
            _that.updatedAt,
            _that.completedAt);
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
            String? title,
            List<BlocCheckListModel> contentList,
            List<Messages> messages,
            bool isCompleted,
            int order,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
            DateTime createdAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
            DateTime updatedAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? completedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case BlocList():
        return $default(
            _that.id,
            _that.title,
            _that.contentList,
            _that.messages,
            _that.isCompleted,
            _that.order,
            _that.createdAt,
            _that.updatedAt,
            _that.completedAt);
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
            String? title,
            List<BlocCheckListModel> contentList,
            List<Messages> messages,
            bool isCompleted,
            int order,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
            DateTime createdAt,
            @JsonKey(
                fromJson: _dateTimeFromJsonNonNull, toJson: _dateTimeToJson)
            DateTime updatedAt,
            @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
            DateTime? completedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case BlocList() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.contentList,
            _that.messages,
            _that.isCompleted,
            _that.order,
            _that.createdAt,
            _that.updatedAt,
            _that.completedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class BlocList with DiagnosticableTreeMixin implements Bloc {
  const BlocList(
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
  factory BlocList.fromJson(Map<String, dynamic> json) =>
      _$BlocListFromJson(json);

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

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlocListCopyWith<BlocList> get copyWith =>
      _$BlocListCopyWithImpl<BlocList>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BlocListToJson(
      this,
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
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
            other is BlocList &&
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

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Bloc(id: $id, title: $title, contentList: $contentList, messages: $messages, isCompleted: $isCompleted, order: $order, createdAt: $createdAt, updatedAt: $updatedAt, completedAt: $completedAt)';
  }
}

/// @nodoc
abstract mixin class $BlocListCopyWith<$Res> implements $BlocCopyWith<$Res> {
  factory $BlocListCopyWith(BlocList value, $Res Function(BlocList) _then) =
      _$BlocListCopyWithImpl;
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
class _$BlocListCopyWithImpl<$Res> implements $BlocListCopyWith<$Res> {
  _$BlocListCopyWithImpl(this._self, this._then);

  final BlocList _self;
  final $Res Function(BlocList) _then;

  /// Create a copy of Bloc
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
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
    return _then(BlocList(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      contentList: null == contentList
          ? _self._contentList
          : contentList // ignore: cast_nullable_to_non_nullable
              as List<BlocCheckListModel>,
      messages: null == messages
          ? _self._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<Messages>,
      isCompleted: null == isCompleted
          ? _self.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      order: null == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
